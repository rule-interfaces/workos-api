public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Role: Hashable, Sendable, JSON.Coded {
        public var slug: String
        public let object: WorkOS.Role.Object
        public var id: String
        public var name: String
        public var type: WorkOS.Role.TypeValue
        public var resourceTypeSlug: String
        public var permissions: [String]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?

        public init(
            slug: String,
            id: String,
            name: String,
            type: WorkOS.Role.TypeValue,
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
            object: WorkOS.Role.Object,
            id: String,
            name: String,
            type: WorkOS.Role.TypeValue,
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

extension WorkOS.Role.Object {
    public var description: String { rawValue }
}

extension WorkOS.Role.TypeValue {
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

extension WorkOS.Role {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case role
    }
}

extension WorkOS.Role {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case environmentRole
        case organizationRole
        case other(String)
    }
}
