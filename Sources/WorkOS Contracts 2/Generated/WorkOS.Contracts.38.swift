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

extension WorkOSContracts2.ProtectedResources {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Permissions: Permissions.Interface, Sendable {
        public protocol Interface {
            func list(id: String, _ query: WorkOSContracts2.ProtectedResources.Permissions.Request.ListQuery) async throws(WorkOS.Failure) -> WorkOS.ProtectedResourcePermissionList
            func create(id: String, _ request: WorkOSContracts2.ProtectedResources.Permissions.Request.Create) async throws(WorkOS.Failure)
            func replace(id: String, permissionSlug: String, _ request: WorkOSContracts2.ProtectedResources.Permissions.Request.Replace) async throws(WorkOS.Failure)
            func delete(id: String, permissionSlug: String) async throws(WorkOS.Failure)
        }
    }
}

extension WorkOSContracts2.ProtectedResources.Permissions: HTTP.Interface {}

extension WorkOSContracts2.ProtectedResources.Permissions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "protected_resources"
        \.id
        "permissions"
        HTTP.Query.form(WorkOSContracts2.ProtectedResources.Permissions.Request.ListQuery.self)
    }
}

extension WorkOSContracts2.ProtectedResources.Permissions.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "protected_resources"
        \.id
        "permissions"
        HTTP.Body.json(WorkOSContracts2.ProtectedResources.Permissions.Request.Create.self)
    }
}

extension WorkOSContracts2.ProtectedResources.Permissions.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "protected_resources"
        \.id
        "permissions"
        \.permissionSlug
        HTTP.Body.json(WorkOSContracts2.ProtectedResources.Permissions.Request.Replace.self)
    }
}

extension WorkOSContracts2.ProtectedResources.Permissions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "protected_resources"
        \.id
        "permissions"
        \.permissionSlug
    }
}

extension WorkOSContracts2.ProtectedResources.Permissions {
    public enum Request {}
}

extension WorkOSContracts2.ProtectedResources.Permissions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var before: String?
        public var after: String?
        public var limit: Int64?
        public var order: WorkOSContracts2.ProtectedResources.Permissions.Request.ListQuery.Order?

        public init(before: String? = nil, after: String? = nil, limit: Int64? = nil, order: WorkOSContracts2.ProtectedResources.Permissions.Request.ListQuery.Order? = nil) {
            self.before = before
            self.after = after
            self.limit = limit
            self.order = order
        }
    }
}

extension WorkOSContracts2.ProtectedResources.Permissions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var permissions: [WorkOSContracts2.ProtectedResources.Permissions.Request.Create.Permissions]

        public init(permissions: [WorkOSContracts2.ProtectedResources.Permissions.Request.Create.Permissions]) {
            self.permissions = permissions
        }
    }
}

extension WorkOSContracts2.ProtectedResources.Permissions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var kind: WorkOSContracts2.ProtectedResources.Permissions.Request.Replace.Kind

        public init(kind: WorkOSContracts2.ProtectedResources.Permissions.Request.Replace.Kind) {
            self.kind = kind
        }
    }
}

extension WorkOSContracts2.ProtectedResources.Permissions.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension WorkOSContracts2.ProtectedResources.Permissions.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case normal
        case desc
        case asc
    }
}

extension WorkOSContracts2.ProtectedResources.Permissions.Request.Create.Permissions.Kind {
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

extension WorkOSContracts2.ProtectedResources.Permissions.Request.Create.Permissions {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `static`
        case rbac
        case other(String)
    }
}

extension WorkOSContracts2.ProtectedResources.Permissions.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Permissions: Hashable, Sendable, JSON.Coded {
        public var slug: String
        public var kind: WorkOSContracts2.ProtectedResources.Permissions.Request.Create.Permissions.Kind

        public init(slug: String, kind: WorkOSContracts2.ProtectedResources.Permissions.Request.Create.Permissions.Kind) {
            self.slug = slug
            self.kind = kind
        }
    }
}

extension WorkOSContracts2.ProtectedResources.Permissions.Request.Replace.Kind {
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

extension WorkOSContracts2.ProtectedResources.Permissions.Request.Replace {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `static`
        case rbac
        case other(String)
    }
}
