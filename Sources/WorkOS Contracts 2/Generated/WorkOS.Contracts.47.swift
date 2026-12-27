public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import WorkOS_Types

extension WorkOSContracts2.Sso {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logout: Logout.Interface, Sendable {
        public protocol Interface {
            var authorize: WorkOSContracts2.Sso.Logout.Authorize { get }
            func get(_ query: WorkOSContracts2.Sso.Logout.Request.GetQuery) async throws(WorkOS.Failure)
        }
    }
}

extension WorkOSContracts2.Sso.Logout: HTTP.Interface {}

extension WorkOSContracts2.Sso.Logout.Get: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "sso/logout"
        HTTP.Query.form(WorkOSContracts2.Sso.Logout.Request.GetQuery.self)
        HTTP.Target.Origin("https://auth.workos.com")
    }
}

extension WorkOSContracts2.Sso.Logout {
    public enum Request {}
}

extension WorkOSContracts2.Sso.Logout.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var token: String

        public init(token: String) {
            self.token = token
        }
    }
}
