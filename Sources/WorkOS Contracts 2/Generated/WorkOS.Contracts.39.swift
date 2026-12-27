public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ProtectedResources: ProtectedResources.Interface, Sendable {
        public protocol Interface {
            var agentBlueprints: WorkOSContracts2.ProtectedResources.AgentBlueprints { get }
            var indicators: WorkOSContracts2.ProtectedResources.Indicators { get }
            var permissions: WorkOSContracts2.ProtectedResources.Permissions { get }
            func list(_ query: WorkOSContracts2.ProtectedResources.Request.ListQuery) async throws(WorkOS.Failure) -> WorkOS.ProtectedResourceList
            func create(_ request: WorkOSContracts2.ProtectedResources.Request.Create) async throws(WorkOS.Failure) -> WorkOS.ProtectedResource
            func get(id: String) async throws(WorkOS.Failure) -> WorkOS.ProtectedResource
            func update(id: String, _ request: WorkOSContracts2.ProtectedResources.Request.Update) async throws(WorkOS.Failure) -> WorkOS.ProtectedResource
            func delete(id: String) async throws(WorkOS.Failure)
        }
    }
}

extension WorkOSContracts2.ProtectedResources: HTTP.Interface {}

extension WorkOSContracts2.ProtectedResources.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "protected_resources"
        HTTP.Query.form(WorkOSContracts2.ProtectedResources.Request.ListQuery.self)
    }
}

extension WorkOSContracts2.ProtectedResources.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "protected_resources"
        HTTP.Body.json(WorkOSContracts2.ProtectedResources.Request.Create.self)
    }
}

extension WorkOSContracts2.ProtectedResources.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "protected_resources"
        \.id
    }
}

extension WorkOSContracts2.ProtectedResources.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "protected_resources"
        \.id
        HTTP.Body.json(WorkOSContracts2.ProtectedResources.Request.Update.self)
    }
}

extension WorkOSContracts2.ProtectedResources.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "protected_resources"
        \.id
    }
}

extension WorkOSContracts2.ProtectedResources {
    public enum Request {}
}

extension WorkOSContracts2.ProtectedResources.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var before: String?
        public var after: String?
        public var limit: Int64?
        public var order: WorkOSContracts2.ProtectedResources.Request.ListQuery.Order?

        public init(before: String? = nil, after: String? = nil, limit: Int64? = nil, order: WorkOSContracts2.ProtectedResources.Request.ListQuery.Order? = nil) {
            self.before = before
            self.after = after
            self.limit = limit
            self.order = order
        }
    }
}

extension WorkOSContracts2.ProtectedResources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var kind: WorkOSContracts2.ProtectedResources.Request.Create.Kind
        public var permissions: [WorkOSContracts2.ProtectedResources.Request.Create.Permissions]?

        public init(name: String, kind: WorkOSContracts2.ProtectedResources.Request.Create.Kind, permissions: [WorkOSContracts2.ProtectedResources.Request.Create.Permissions]? = nil) {
            self.name = name
            self.kind = kind
            self.permissions = permissions
        }
    }
}

extension WorkOSContracts2.ProtectedResources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String

        public init(name: String) {
            self.name = name
        }
    }
}

extension WorkOSContracts2.ProtectedResources.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension WorkOSContracts2.ProtectedResources.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case normal
        case desc
        case asc
    }
}

extension WorkOSContracts2.ProtectedResources.Request.Create.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mcp": .mcp
            case "api": .api
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mcp: "mcp"
        case .api: "api"
        case .other(let value): value
        }
    }
}

extension WorkOSContracts2.ProtectedResources.Request.Create.Permissions.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "static": .`static`
            case "rbac": .rbac
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`static`: "static"
        case .rbac: "rbac"
        case .other(let value): value
        }
    }
}

extension WorkOSContracts2.ProtectedResources.Request.Create.Permissions {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `static`
        case rbac
        case other(String)
    }
}

extension WorkOSContracts2.ProtectedResources.Request.Create {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mcp
        case api
        case other(String)
    }
}

extension WorkOSContracts2.ProtectedResources.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Permissions: Hashable, Sendable, JSON.Coded {
        public var slug: String
        public var kind: WorkOSContracts2.ProtectedResources.Request.Create.Permissions.Kind

        public init(slug: String, kind: WorkOSContracts2.ProtectedResources.Request.Create.Permissions.Kind) {
            self.slug = slug
            self.kind = kind
        }
    }
}
