#if HTTPClient
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Synchronization
    import Testing
    import WorkOS
    import WorkOS_HTTP_Client

    @Suite struct `WorkOS Tests` {}

    extension `WorkOS Tests` {
        @Test
        func `the client sends a whole request with the key and the idempotency key`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: #"{"success":true}"#.utf8.map(Byte.init(bitPattern:)))
            }
            let client = try WorkOS.client(key: "sk_test", over: network)
            let reply = try await WorkOS.Path(WorkOS.API(over: client)).auditLogs.events.create(
                .init(idempotencyKey: "key-1"),
                .init(
                    organizationId: "org_1",
                    event: .init(
                        action: "user.signed_in",
                        actor: .init(id: "user_1", type: "user"),
                        targets: [.init(id: "team_1", type: "team")],
                        context: .init(location: "203.0.113.1")
                    )
                )
            )

            #expect(reply.success)
            let request = try #require(asked.withLock { $0.first })
            #expect(request.method == .post)
            #expect(request.target.reference == "https://api.workos.com/audit_logs/events")
            #expect(request.headers[.authorization].map(\.text) == ["Bearer sk_test"])
            #expect(request.headers[.init(unchecked: "idempotency-key")].map(\.text) == ["key-1"])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(
                Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
                    == #"{"organization_id":"org_1","event":{"action":"user.signed_in","actor":{"id":"user_1","type":"user"},"targets":[{"id":"team_1","type":"team"}],"context":{"location":"203.0.113.1"}}}"#
            )
        }

        @Test(arguments: [
            (WorkOS.Environment.production, "https://api.workos.com"),
            (.staging, "https://api.workos-test.com"),
        ])
        func `each environment has its origin`(environment: WorkOS.Environment, origin: Swift.String) {
            #expect(WorkOS.origin(of: environment).description == origin)
        }

        @Test
        func `the client sends a user's token as bearer to the environment`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .accepted)
            }
            let token = WorkOS.Token(rawValue: "token_01")
            let client = try WorkOS.client(token: token, at: WorkOS.origin(of: .staging), over: network)
            try await WorkOS.Path(WorkOS.API(over: client)).organization("org_1").delete()
            let request = try #require(asked.withLock { $0.first })

            #expect(request.target.reference == "https://api.workos-test.com/organizations/org_1")
            #expect(request.headers[.authorization].map(\.text) == ["Bearer token_01"])
        }
    }
#endif
