public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import WorkOS_Types

extension WorkOSContracts3.UserManagement.Sessions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Revoke: Revoke.Interface, Sendable {
        public protocol Interface {
            func create(_ request: WorkOSContracts3.UserManagement.Sessions.Revoke.Request.Create) async throws(WorkOS.Failure)
        }
    }
}

extension WorkOSContracts3.UserManagement.Sessions.Revoke: HTTP.Interface {}

extension WorkOSContracts3.UserManagement.Sessions.Revoke.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "user_management/sessions/revoke"
        HTTP.Body.json(WorkOSContracts3.UserManagement.Sessions.Revoke.Request.Create.self)
    }
}

extension WorkOSContracts3.UserManagement.Sessions.Revoke {
    public enum Request {}
}

extension WorkOSContracts3.UserManagement.Sessions.Revoke.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var sessionId: String

        public init(sessionId: String) {
            self.sessionId = sessionId
        }
    }
}
