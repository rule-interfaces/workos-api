public import Coder
public import HTTP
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

extension WorkOSContracts1.Authorization.Organizations.Roles {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Permissions: Permissions.Interface, Sendable {
        public protocol Interface {
            func create(
                id: String,
                slug: String,
                _ request: WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Request.Create
            ) async throws(WorkOS.Failure) -> WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Reply.Create
            func replace(
                id: String,
                slug: String,
                _ request: WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Request.Replace
            ) async throws(WorkOS.Failure) -> WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Reply.Replace
            func delete(id: String, slug: String, permissionSlug: String) async throws(WorkOS.Failure) -> WorkOS.Role
        }
    }
}

extension WorkOSContracts1.Authorization.Organizations.Roles.Permissions: HTTP.Interface {}

extension WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "authorization/organizations"
        \.id
        "roles"
        \.slug
        "permissions"
        HTTP.Body.json(WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Request.Create.self)
    }
}

extension WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "authorization/organizations"
        \.id
        "roles"
        \.slug
        "permissions"
        HTTP.Body.json(WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Request.Replace.self)
    }
}

extension WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "authorization/organizations"
        \.id
        "roles"
        \.slug
        "permissions"
        \.permissionSlug
    }
}

extension WorkOSContracts1.Authorization.Organizations.Roles.Permissions {
    public enum Request {}
}

extension WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var slug: String

        public init(slug: String) {
            self.slug = slug
        }
    }
}

extension WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var permissions: [String]

        public init(permissions: [String]) {
            self.permissions = permissions
        }
    }
}

extension WorkOSContracts1.Authorization.Organizations.Roles.Permissions {
    public enum Reply {}
}

extension WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var slug: String
        public let object: WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Reply.Create.Object
        public var id: String
        public var name: String
        public var type: WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Reply.Create.TypeValue
        public var resourceTypeSlug: String
        public var permissions: [String]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?

        public init(
            slug: String,
            id: String,
            name: String,
            type: WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Reply.Create.TypeValue,
            resourceTypeSlug: String,
            permissions: [String],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil
        ) {
            self.slug = slug
            self.id = id
            self.name = name
            self.type = type
            self.resourceTypeSlug = resourceTypeSlug
            self.permissions = permissions
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.object = .role
        }

        private init(
            slug: String,
            object: WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Reply.Create.Object,
            id: String,
            name: String,
            type: WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Reply.Create.TypeValue,
            resourceTypeSlug: String,
            permissions: [String],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String?
        ) {
            self.slug = slug
            self.object = object
            self.id = id
            self.name = name
            self.type = type
            self.resourceTypeSlug = resourceTypeSlug
            self.permissions = permissions
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
        }
    }
}

extension WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var slug: String
        public let object: WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Reply.Replace.Object
        public var id: String
        public var name: String
        public var type: WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Reply.Replace.TypeValue
        public var resourceTypeSlug: String
        public var permissions: [String]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?

        public init(
            slug: String,
            id: String,
            name: String,
            type: WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Reply.Replace.TypeValue,
            resourceTypeSlug: String,
            permissions: [String],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil
        ) {
            self.slug = slug
            self.id = id
            self.name = name
            self.type = type
            self.resourceTypeSlug = resourceTypeSlug
            self.permissions = permissions
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.object = .role
        }

        private init(
            slug: String,
            object: WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Reply.Replace.Object,
            id: String,
            name: String,
            type: WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Reply.Replace.TypeValue,
            resourceTypeSlug: String,
            permissions: [String],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String?
        ) {
            self.slug = slug
            self.object = object
            self.id = id
            self.name = name
            self.type = type
            self.resourceTypeSlug = resourceTypeSlug
            self.permissions = permissions
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
        }
    }
}

extension WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Reply.Create.Object {
    public var description: String { rawValue }
}

extension WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Reply.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EnvironmentRole": .environmentRole
            case "OrganizationRole": .organizationRole
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .environmentRole: "EnvironmentRole"
        case .organizationRole: "OrganizationRole"
        case .other(let value): value
        }
    }
}

extension WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Reply.Create {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case role
    }
}

extension WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Reply.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case environmentRole
        case organizationRole
        case other(String)
    }
}

extension WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Reply.Replace.Object {
    public var description: String { rawValue }
}

extension WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Reply.Replace.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EnvironmentRole": .environmentRole
            case "OrganizationRole": .organizationRole
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .environmentRole: "EnvironmentRole"
        case .organizationRole: "OrganizationRole"
        case .other(let value): value
        }
    }
}

extension WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Reply.Replace {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case role
    }
}

extension WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Reply.Replace {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case environmentRole
        case organizationRole
        case other(String)
    }
}
