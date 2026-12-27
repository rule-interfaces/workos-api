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

extension WorkOSContracts1.Authorization.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Roles: Roles.Interface, Sendable {
        public protocol Interface {
            var permissions: WorkOSContracts1.Authorization.Organizations.Roles.Permissions { get }
            func list(id: String) async throws(WorkOS.Failure) -> WorkOS.RoleList
            func create(
                id: String,
                _ request: WorkOSContracts1.Authorization.Organizations.Roles.Request.Create
            ) async throws(WorkOS.Failure) -> WorkOSContracts1.Authorization.Organizations.Roles.Reply.Create
            func get(id: String, slug: String) async throws(WorkOS.Failure) -> WorkOSContracts1.Authorization.Organizations.Roles.Reply.Get
            func update(
                id: String,
                slug: String,
                _ request: WorkOSContracts1.Authorization.Organizations.Roles.Request.Update
            ) async throws(WorkOS.Failure) -> WorkOSContracts1.Authorization.Organizations.Roles.Reply.Update
            func delete(id: String, slug: String) async throws(WorkOS.Failure)
        }
    }
}

extension WorkOSContracts1.Authorization.Organizations.Roles: HTTP.Interface {}

extension WorkOSContracts1.Authorization.Organizations.Roles.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "authorization/organizations"
        \.id
        "roles"
    }
}

extension WorkOSContracts1.Authorization.Organizations.Roles.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "authorization/organizations"
        \.id
        "roles"
        HTTP.Body.json(WorkOSContracts1.Authorization.Organizations.Roles.Request.Create.self)
    }
}

extension WorkOSContracts1.Authorization.Organizations.Roles.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "authorization/organizations"
        \.id
        "roles"
        \.slug
    }
}

extension WorkOSContracts1.Authorization.Organizations.Roles.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "authorization/organizations"
        \.id
        "roles"
        \.slug
        HTTP.Body.json(WorkOSContracts1.Authorization.Organizations.Roles.Request.Update.self)
    }
}

extension WorkOSContracts1.Authorization.Organizations.Roles.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "authorization/organizations"
        \.id
        "roles"
        \.slug
    }
}

extension WorkOSContracts1.Authorization.Organizations.Roles {
    public enum Request {}
}

extension WorkOSContracts1.Authorization.Organizations.Roles.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var slug: String?
        public var description: String?
        public var resourceTypeSlug: String?

        public init(name: String, slug: String? = nil, description: String? = nil, resourceTypeSlug: String? = nil) {
            self.name = name
            self.slug = slug
            self.description = description
            self.resourceTypeSlug = resourceTypeSlug
        }
    }
}

extension WorkOSContracts1.Authorization.Organizations.Roles.Request {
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

extension WorkOSContracts1.Authorization.Organizations.Roles {
    public enum Reply {}
}

extension WorkOSContracts1.Authorization.Organizations.Roles.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var slug: String
        public let object: WorkOSContracts1.Authorization.Organizations.Roles.Reply.Create.Object
        public var id: String
        public var name: String
        public var type: WorkOSContracts1.Authorization.Organizations.Roles.Reply.Create.TypeValue
        public var resourceTypeSlug: String
        public var permissions: [String]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?

        public init(
            slug: String,
            id: String,
            name: String,
            type: WorkOSContracts1.Authorization.Organizations.Roles.Reply.Create.TypeValue,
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
            object: WorkOSContracts1.Authorization.Organizations.Roles.Reply.Create.Object,
            id: String,
            name: String,
            type: WorkOSContracts1.Authorization.Organizations.Roles.Reply.Create.TypeValue,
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

extension WorkOSContracts1.Authorization.Organizations.Roles.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Get: Hashable, Sendable, JSON.Coded {
        public var slug: String
        public let object: WorkOSContracts1.Authorization.Organizations.Roles.Reply.Get.Object
        public var id: String
        public var name: String
        public var type: WorkOSContracts1.Authorization.Organizations.Roles.Reply.Get.TypeValue
        public var resourceTypeSlug: String
        public var permissions: [String]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?

        public init(
            slug: String,
            id: String,
            name: String,
            type: WorkOSContracts1.Authorization.Organizations.Roles.Reply.Get.TypeValue,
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
            object: WorkOSContracts1.Authorization.Organizations.Roles.Reply.Get.Object,
            id: String,
            name: String,
            type: WorkOSContracts1.Authorization.Organizations.Roles.Reply.Get.TypeValue,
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

extension WorkOSContracts1.Authorization.Organizations.Roles.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var slug: String
        public let object: WorkOSContracts1.Authorization.Organizations.Roles.Reply.Update.Object
        public var id: String
        public var name: String
        public var type: WorkOSContracts1.Authorization.Organizations.Roles.Reply.Update.TypeValue
        public var resourceTypeSlug: String
        public var permissions: [String]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?

        public init(
            slug: String,
            id: String,
            name: String,
            type: WorkOSContracts1.Authorization.Organizations.Roles.Reply.Update.TypeValue,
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
            object: WorkOSContracts1.Authorization.Organizations.Roles.Reply.Update.Object,
            id: String,
            name: String,
            type: WorkOSContracts1.Authorization.Organizations.Roles.Reply.Update.TypeValue,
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

extension WorkOSContracts1.Authorization.Organizations.Roles.Reply.Create.Object {
    public var description: String { rawValue }
}

extension WorkOSContracts1.Authorization.Organizations.Roles.Reply.Create.TypeValue {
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

extension WorkOSContracts1.Authorization.Organizations.Roles.Reply.Create {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case role
    }
}

extension WorkOSContracts1.Authorization.Organizations.Roles.Reply.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case environmentRole
        case organizationRole
        case other(String)
    }
}

extension WorkOSContracts1.Authorization.Organizations.Roles.Reply.Get.Object {
    public var description: String { rawValue }
}

extension WorkOSContracts1.Authorization.Organizations.Roles.Reply.Get.TypeValue {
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

extension WorkOSContracts1.Authorization.Organizations.Roles.Reply.Get {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case role
    }
}

extension WorkOSContracts1.Authorization.Organizations.Roles.Reply.Get {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case environmentRole
        case organizationRole
        case other(String)
    }
}

extension WorkOSContracts1.Authorization.Organizations.Roles.Reply.Update.Object {
    public var description: String { rawValue }
}

extension WorkOSContracts1.Authorization.Organizations.Roles.Reply.Update.TypeValue {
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

extension WorkOSContracts1.Authorization.Organizations.Roles.Reply.Update {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case role
    }
}

extension WorkOSContracts1.Authorization.Organizations.Roles.Reply.Update {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case environmentRole
        case organizationRole
        case other(String)
    }
}
