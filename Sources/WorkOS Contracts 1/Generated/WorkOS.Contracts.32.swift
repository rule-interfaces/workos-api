public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts1.Authorization.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DefaultRole: DefaultRole.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(WorkOS.Failure) -> WorkOS.Role
            func replace(id: String, _ request: WorkOSContracts1.Authorization.Organizations.DefaultRole.Request.Replace) async throws(WorkOS.Failure) -> WorkOS.Role
        }
    }
}

extension WorkOSContracts1.Authorization.Organizations.DefaultRole: HTTP.Interface {}

extension WorkOSContracts1.Authorization.Organizations.DefaultRole.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "authorization/organizations"
        \.id
        "default_role"
    }
}

extension WorkOSContracts1.Authorization.Organizations.DefaultRole.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "authorization/organizations"
        \.id
        "default_role"
        HTTP.Body.json(WorkOSContracts1.Authorization.Organizations.DefaultRole.Request.Replace.self)
    }
}

extension WorkOSContracts1.Authorization.Organizations.DefaultRole {
    public enum Request {}
}

extension WorkOSContracts1.Authorization.Organizations.DefaultRole.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var roleSlug: String

        public init(roleSlug: String) {
            self.roleSlug = roleSlug
        }
    }
}
