#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Testing
    import WorkOS
    import WorkOS_HTTP_Client

    extension Allocations {
        @Test
        func `Origin and client`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let key: WorkOS.Key = "sk_test"
            let token: WorkOS.Token = "token"
            let origin = IETF.RFC.`3986`.URI(unchecked: "https://api.workos.com")
            Self.record("WorkOS.origin(of:)", expected: 3) { Benchmark.consume(WorkOS.origin(of: .production)) }
            // CEILING: the Bearer value, its field and the two steps of the client that it is added to.
            Self.record("WorkOS.client(key:at:over:)", expected: 14) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try WorkOS.client(key: key, at: origin, over: network))
                } catch {}
            }
            // CEILING: the Bearer value, its field and the two steps of the client that it is added to.
            Self.record("WorkOS.client(token:at:over:)", expected: 14) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try WorkOS.client(token: token, at: origin, over: network))
                } catch {}
            }
        }
    }
#endif
