import Testing
import WorkOS
import WorkOS_Test_Support

@Suite struct `WorkOS.API.Laws Tests` {}

extension `WorkOS.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: WorkOS.API.Call = .organizations(.delete(.init(id: "org_1")))
        let api = WorkOS.API(sending: { request in
            guard request.target.reference == "/organizations/org_1" else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .accepted)
        })

        #expect(try WorkOS.API.router.request(for: call).target.reference == "/organizations/org_1")
        #expect(try WorkOS.API.Laws.reads(call))
        try await WorkOS.Path(api).organization("org_1").delete()
    }
}
