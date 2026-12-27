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

extension WorkOSContracts1.Authorization {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Roles: Roles.Interface, Sendable {
        public protocol Interface {
            var permissions: WorkOSContracts1.Authorization.Roles.Permissions { get }
            func list() async throws(WorkOS.Failure) -> WorkOS.RoleList
            func create(_ request: WorkOSContracts1.Authorization.Roles.Request.Create) async throws(WorkOS.Failure) -> WorkOSContracts1.Authorization.Roles.Reply.Create
            func get(slug: String) async throws(WorkOS.Failure) -> WorkOS.Role
            func update(slug: String, _ request: WorkOSContracts1.Authorization.Roles.Request.Update) async throws(WorkOS.Failure) -> WorkOSContracts1.Authorization.Roles.Reply.Update
        }
    }
}

extension WorkOSContracts1.Authorization.Roles: HTTP.Interface {}

extension WorkOSContracts1.Authorization.Roles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "authorization/roles"
    }
}

extension WorkOSContracts1.Authorization.Roles.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "authorization/roles"
        HTTP.Body.json(WorkOSContracts1.Authorization.Roles.Request.Create.self)
    }
}

extension WorkOSContracts1.Authorization.Roles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "authorization/roles"
        \.slug
    }
}

extension WorkOSContracts1.Authorization.Roles.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "authorization/roles"
        \.slug
        HTTP.Body.json(WorkOSContracts1.Authorization.Roles.Request.Update.self)
    }
}

extension WorkOSContracts1.Authorization.Roles {
    public enum Request {}
}

extension WorkOSContracts1.Authorization.Roles.Request {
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

extension WorkOSContracts1.Authorization.Roles.Request {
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

extension WorkOSContracts1.Authorization.Roles {
    public enum Reply {}
}

extension WorkOSContracts1.Authorization.Roles.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var slug: String
        public let object: WorkOSContracts1.Authorization.Roles.Reply.Create.Object
        public var id: String
        public var name: String
        public var type: WorkOSContracts1.Authorization.Roles.Reply.Create.TypeValue
        public var resourceTypeSlug: String
        public var permissions: [String]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?

        public init(
            slug: String,
            id: String,
            name: String,
            type: WorkOSContracts1.Authorization.Roles.Reply.Create.TypeValue,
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
            object: WorkOSContracts1.Authorization.Roles.Reply.Create.Object,
            id: String,
            name: String,
            type: WorkOSContracts1.Authorization.Roles.Reply.Create.TypeValue,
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

extension WorkOSContracts1.Authorization.Roles.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var slug: String
        public let object: WorkOSContracts1.Authorization.Roles.Reply.Update.Object
        public var id: String
        public var name: String
        public var type: WorkOSContracts1.Authorization.Roles.Reply.Update.TypeValue
        public var resourceTypeSlug: String
        public var permissions: [String]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?

        public init(
            slug: String,
            id: String,
            name: String,
            type: WorkOSContracts1.Authorization.Roles.Reply.Update.TypeValue,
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
            object: WorkOSContracts1.Authorization.Roles.Reply.Update.Object,
            id: String,
            name: String,
            type: WorkOSContracts1.Authorization.Roles.Reply.Update.TypeValue,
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

extension WorkOSContracts1.Authorization.Roles.Reply.Create.Object {
    public var description: String { rawValue }
}

extension WorkOSContracts1.Authorization.Roles.Reply.Create.TypeValue {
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

extension WorkOSContracts1.Authorization.Roles.Reply.Create {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case role
    }
}

extension WorkOSContracts1.Authorization.Roles.Reply.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case environmentRole
        case organizationRole
        case other(String)
    }
}

extension WorkOSContracts1.Authorization.Roles.Reply.Update.Object {
    public var description: String { rawValue }
}

extension WorkOSContracts1.Authorization.Roles.Reply.Update.TypeValue {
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

extension WorkOSContracts1.Authorization.Roles.Reply.Update {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case role
    }
}

extension WorkOSContracts1.Authorization.Roles.Reply.Update {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case environmentRole
        case organizationRole
        case other(String)
    }
}
