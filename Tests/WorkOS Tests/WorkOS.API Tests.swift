import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import JSON
import Testing
import WorkOS

@Suite struct `WorkOS.API Tests` {}

extension `WorkOS.API Tests` {
    static func text(_ content: [Byte]?) -> Swift.String {
        Swift::String(decoding: (content ?? []).map(\.bitPattern), as: UTF8.self)
    }

    static func json(_ text: Swift.String) throws -> JSON {
        let bytes = text.utf8.map(Byte.init(bitPattern:))
        return try JSON.coder.parse(bytes.span)
    }

    static func members(_ json: JSON) -> [Swift.String: JSON] {
        Dictionary(uniqueKeysWithValues: (json.object ?? []).map { ($0.key, $0.value) })
    }

    static func answering(_ status: IETF.RFC.`9110`.Status, _ body: Swift.String = "") -> WorkOS.Path {
        WorkOS.Path(
            WorkOS.API(sending: { _ in
                HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            })
        )
    }

    @Test
    func `the example of an authentication factor is sent as the description gives it`() throws {
        let example =
            #"{"type":"totp","phone_number":"+15555555555","totp_issuer":"Foo Corp","totp_user":"alan.turing@example.com","user_id":"user_01E4ZCR3C56J083X43JQXF3JK5"}"#
        let request = try WorkOS.API.Auth.Factors.Enroll.Request.Create.coder.parse(json: Self.json(example))
        let call = WorkOS.API.Call.auth(.factors(.enroll(.create(.init(request)))))
        let sent = try WorkOS.API.router.request(for: call)

        #expect(sent.method == .post)
        #expect(sent.target.reference == "/auth/factors/enroll")
        #expect(try Self.members(Self.json(Self.text(sent.content))) == Self.members(Self.json(example)))
    }

    @Test
    func `the example of an event list is read as the events it holds`() async throws {
        let example =
            #"{"object":"list","data":[{"object":"event","id":"event_01EHZNVPK3SFK441A1RGBFSHRT","event":"dsync.user.created","data":{"id":"directory_user_01E1JG7J09H96KYP8HM9B0G5SJ","directory_id":"directory_01ECAZ4NV9QMV47GW873HDCX74","organization_id":"org_01EZTR6WYX1A0DSE2CYMGXQ24Y","state":"active","email":"veda@foo-corp.com","emails":[{"primary":true,"type":"work","value":"veda@foo-corp.com"}],"idp_id":"2836","object":"directory_user","username":"veda@foo-corp.com","last_name":"Torp","first_name":"Veda","raw_attributes":{},"custom_attributes":{},"created_at":"2021-06-25T19:07:33.155Z","updated_at":"2021-06-25T19:07:33.155Z"},"created_at":"2021-06-25T19:07:33.155Z","context":{}}],"list_metadata":{"after":"event_01EHZNVPK3SFK441A1RGBFSHRT"}}"#
        let workos = Self.answering(.ok, example)
        let list = try await workos.events.list(events: ["dsync.user.created"])

        guard case .dsyncUserCreated(let created) = list.data.first else {
            Issue.record("read as another event")
            return
        }
        #expect(created.id == "event_01EHZNVPK3SFK441A1RGBFSHRT")
        #expect(created.data.id == "directory_user_01E1JG7J09H96KYP8HM9B0G5SJ")
        #expect(created.createdAt.text == "2021-06-25T19:07:33.155Z")
    }

    @Test(
        arguments: [
            (#"{"code":"entity_not_found","message":"Not found"}"#, "entity_not_found", "Not found"),
            (#"{"error":"invalid_grant","error_description":"The code has expired"}"#, "invalid_grant", "The code has expired"),
            (#"{"message":"Unauthorized"}"#, nil, "Unauthorized"),
            ("Bad Gateway", nil, nil),
        ] as [(Swift.String, Swift.String?, Swift.String?)]
    )
    func `a refusal gives WorkOS's code and words`(body: Swift.String, code: Swift.String?, reason: Swift.String?) async {
        let workos = Self.answering(.notFound, body)

        await #expect(throws: WorkOS.Failure.refused(.notFound, code: code, reason: reason)) {
            _ = try await workos.events.list(events: ["dsync.user.created"])
        }
    }

    @Test
    func `a refusal is written as it is read`() throws {
        let failure = WorkOS.Failure.refused(.badRequest, code: "validation_failed", reason: "no email")
        var response = HTTP.Router.Response(status: .ok)
        try WorkOS.Failure.refusal.serialize(failure, into: &response)

        #expect(try WorkOS.Failure.refusal.parse(&response) == failure)
    }

    @Test
    func `a transport that fails gives unreachable`() async {
        struct Offline: Swift.Error {}
        let api = WorkOS.API(sending: { _ async throws(Offline) -> HTTP.Router.Response in throw Offline() })

        await #expect(throws: WorkOS.Failure.unreachable) {
            _ = try await WorkOS.Path(api).events.list(events: ["dsync.user.created"])
        }
    }

    @Test
    func `a reply that cannot be read gives unreadable`() async {
        await #expect(throws: WorkOS.Failure.unreadable) {
            _ = try await Self.answering(.ok, "Bad Gateway").events.list(events: ["dsync.user.created"])
        }
    }
}
