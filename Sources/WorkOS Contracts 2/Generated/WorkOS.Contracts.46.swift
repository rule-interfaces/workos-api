public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts2.Sso.Logout {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authorize: Authorize.Interface, Sendable {
        public protocol Interface {
            func create(
                _ request: WorkOSContracts2.Sso.Logout.Authorize.Request.Create
            ) async throws(WorkOS.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, WorkOSContracts2.Sso.Logout.Authorize.Reply.CreateReply>
        }
    }
}

extension WorkOSContracts2.Sso.Logout.Authorize: HTTP.Interface {}

extension WorkOSContracts2.Sso.Logout.Authorize.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "sso/logout/authorize"
        HTTP.Body.json(WorkOSContracts2.Sso.Logout.Authorize.Request.Create.self)
        HTTP.Target.Origin("https://auth.workos.com")
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<WorkOSContracts2.Sso.Logout.Authorize.Reply.CreateReply>>, WorkOS.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), WorkOSContracts2.Sso.Logout.Authorize.Reply.CreateReply.coder), or: WorkOS.Failure.refusal)
    }
}

extension WorkOSContracts2.Sso.Logout.Authorize {
    public enum Request {}
}

extension WorkOSContracts2.Sso.Logout.Authorize.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var profileId: String

        public init(profileId: String) {
            self.profileId = profileId
        }
    }
}

extension WorkOSContracts2.Sso.Logout.Authorize {
    public enum Reply {}
}

extension WorkOSContracts2.Sso.Logout.Authorize.Reply {
    public enum CreateReply: Hashable, Sendable {
        case ok(WorkOS.SsoLogoutAuthorizeResponse)
        case created
    }
}

extension WorkOSContracts2.Sso.Logout.Authorize.Reply.CreateReply {
    static var coder: HTTP.Reply.Cases<WorkOSContracts2.Sso.Logout.Authorize.Reply.CreateReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.JSON(WorkOS.SsoLogoutAuthorizeResponse.coder).parse(&reply))
                case 201: .created
                default: throw .malformed
                }
            },
            writing: { (value: WorkOSContracts2.Sso.Logout.Authorize.Reply.CreateReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.JSON(WorkOS.SsoLogoutAuthorizeResponse.coder).serialize(value, into: &reply)
                case (.created, 201): break
                default: throw .unprintable
                }
            }
        )
    }
}
