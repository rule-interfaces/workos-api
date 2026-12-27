public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts3.UserManagement {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct JwtTemplate: JwtTemplate.Interface, Sendable {
        public protocol Interface {
            func get() async throws(WorkOS.Failure) -> WorkOS.JwtTemplate
            func update(_ request: WorkOSContracts3.UserManagement.JwtTemplate.Request.Update) async throws(WorkOS.Failure) -> WorkOS.JwtTemplate
        }
    }
}

extension WorkOSContracts3.UserManagement.JwtTemplate: HTTP.Interface {}

extension WorkOSContracts3.UserManagement.JwtTemplate.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "user_management/jwt_template"
    }
}

extension WorkOSContracts3.UserManagement.JwtTemplate.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "user_management/jwt_template"
        HTTP.Body.json(WorkOSContracts3.UserManagement.JwtTemplate.Request.Update.self)
    }
}

extension WorkOSContracts3.UserManagement.JwtTemplate {
    public enum Request {}
}

extension WorkOSContracts3.UserManagement.JwtTemplate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var content: String

        public init(content: String) {
            self.content = content
        }
    }
}
