public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts1.Authorization {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Permissions: Permissions.Interface, Sendable {
        public protocol Interface {
            func list(_ query: WorkOSContracts1.Authorization.Permissions.Request.ListQuery) async throws(WorkOS.Failure) -> WorkOS.AuthorizationPermissionList
            func create(_ request: WorkOSContracts1.Authorization.Permissions.Request.Create) async throws(WorkOS.Failure) -> WorkOSContracts1.Authorization.Permissions.Reply.Create
            func get(slug: String) async throws(WorkOS.Failure) -> WorkOS.AuthorizationPermission
            func update(slug: String, _ request: WorkOSContracts1.Authorization.Permissions.Request.Update) async throws(WorkOS.Failure) -> WorkOS.AuthorizationPermission
            func delete(slug: String) async throws(WorkOS.Failure)
        }
    }
}

extension WorkOSContracts1.Authorization.Permissions: HTTP.Interface {}

extension WorkOSContracts1.Authorization.Permissions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "authorization/permissions"
        HTTP.Query.form(WorkOSContracts1.Authorization.Permissions.Request.ListQuery.self)
    }
}

extension WorkOSContracts1.Authorization.Permissions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "authorization/permissions"
        HTTP.Body.json(WorkOSContracts1.Authorization.Permissions.Request.Create.self)
    }
}

extension WorkOSContracts1.Authorization.Permissions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "authorization/permissions"
        \.slug
    }
}

extension WorkOSContracts1.Authorization.Permissions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "authorization/permissions"
        \.slug
        HTTP.Body.json(WorkOSContracts1.Authorization.Permissions.Request.Update.self)
    }
}

extension WorkOSContracts1.Authorization.Permissions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "authorization/permissions"
        \.slug
    }
}

extension WorkOSContracts1.Authorization.Permissions {
    public enum Request {}
}

extension WorkOSContracts1.Authorization.Permissions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var before: String?
        public var after: String?
        public var limit: Int64?
        public var order: WorkOSContracts1.Authorization.Permissions.Request.ListQuery.Order?

        public init(before: String? = nil, after: String? = nil, limit: Int64? = nil, order: WorkOSContracts1.Authorization.Permissions.Request.ListQuery.Order? = nil) {
            self.before = before
            self.after = after
            self.limit = limit
            self.order = order
        }
    }
}

extension WorkOSContracts1.Authorization.Permissions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var slug: String
        public var name: String
        public var description: String?
        public var resourceTypeSlug: String?

        public init(slug: String, name: String, description: String? = nil, resourceTypeSlug: String? = nil) {
            self.slug = slug
            self.name = name
            self.description = description
            self.resourceTypeSlug = resourceTypeSlug
        }
    }
}

extension WorkOSContracts1.Authorization.Permissions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?

        public init(name: String? = nil, description: String? = nil) {
            self.name = name
            self.description = description
        }
    }
}

extension WorkOSContracts1.Authorization.Permissions {
    public enum Reply {}
}

extension WorkOSContracts1.Authorization.Permissions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public let object: WorkOSContracts1.Authorization.Permissions.Reply.Create.Object
        public var id: String
        public var slug: String
        public var name: String
        public var system: Bool
        public var resourceTypeSlug: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?

        public init(
            id: String,
            slug: String,
            name: String,
            system: Bool,
            resourceTypeSlug: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil
        ) {
            self.id = id
            self.slug = slug
            self.name = name
            self.system = system
            self.resourceTypeSlug = resourceTypeSlug
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.object = .permission
        }

        private init(
            object: WorkOSContracts1.Authorization.Permissions.Reply.Create.Object,
            id: String,
            slug: String,
            name: String,
            system: Bool,
            resourceTypeSlug: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String?
        ) {
            self.object = object
            self.id = id
            self.slug = slug
            self.name = name
            self.system = system
            self.resourceTypeSlug = resourceTypeSlug
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
        }
    }
}

extension WorkOSContracts1.Authorization.Permissions.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension WorkOSContracts1.Authorization.Permissions.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case normal
        case desc
        case asc
    }
}

extension WorkOSContracts1.Authorization.Permissions.Reply.Create.Object {
    public var description: String { rawValue }
}

extension WorkOSContracts1.Authorization.Permissions.Reply.Create {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case permission
    }
}
