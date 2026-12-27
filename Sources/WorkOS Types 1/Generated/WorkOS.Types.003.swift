public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentBlueprint: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.AgentBlueprint.Object
        public var id: String
        public var name: String
        public var permissionsEnforcement: WorkOS.AgentBlueprint.PermissionsEnforcement
        public var allowedAuthMethods: [WorkOS.AgentBlueprint.AllowedAuthMethods]
        public var permissions: [String]
        public var scopedPermissions: [WorkOS.AgentBlueprint.ScopedPermissions]
        public var invocableBy: WorkOS.AgentBlueprint.InvocableBy
        public var invocableAs: WorkOS.AgentBlueprint.InvocableAs
        public var sessionSettings: WorkOS.AgentBlueprint.SessionSettings
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?
        public var connectors: [WorkOS.AgentBlueprint.Connectors]?

        public init(
            id: String,
            name: String,
            permissionsEnforcement: WorkOS.AgentBlueprint.PermissionsEnforcement,
            allowedAuthMethods: [WorkOS.AgentBlueprint.AllowedAuthMethods],
            permissions: [String],
            scopedPermissions: [WorkOS.AgentBlueprint.ScopedPermissions],
            invocableBy: WorkOS.AgentBlueprint.InvocableBy,
            invocableAs: WorkOS.AgentBlueprint.InvocableAs,
            sessionSettings: WorkOS.AgentBlueprint.SessionSettings,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil,
            connectors: [WorkOS.AgentBlueprint.Connectors]? = nil
        ) {
            self.id = id
            self.name = name
            self.permissionsEnforcement = permissionsEnforcement
            self.allowedAuthMethods = allowedAuthMethods
            self.permissions = permissions
            self.scopedPermissions = scopedPermissions
            self.invocableBy = invocableBy
            self.invocableAs = invocableAs
            self.sessionSettings = sessionSettings
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.connectors = connectors
            self.object = .agentBlueprint
        }

        private init(
            object: WorkOS.AgentBlueprint.Object,
            id: String,
            name: String,
            permissionsEnforcement: WorkOS.AgentBlueprint.PermissionsEnforcement,
            allowedAuthMethods: [WorkOS.AgentBlueprint.AllowedAuthMethods],
            permissions: [String],
            scopedPermissions: [WorkOS.AgentBlueprint.ScopedPermissions],
            invocableBy: WorkOS.AgentBlueprint.InvocableBy,
            invocableAs: WorkOS.AgentBlueprint.InvocableAs,
            sessionSettings: WorkOS.AgentBlueprint.SessionSettings,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String?,
            connectors: [WorkOS.AgentBlueprint.Connectors]?
        ) {
            self.object = object
            self.id = id
            self.name = name
            self.permissionsEnforcement = permissionsEnforcement
            self.allowedAuthMethods = allowedAuthMethods
            self.permissions = permissions
            self.scopedPermissions = scopedPermissions
            self.invocableBy = invocableBy
            self.invocableAs = invocableAs
            self.sessionSettings = sessionSettings
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.connectors = connectors
        }
    }
}

extension WorkOS.AgentBlueprint.Object {
    public var description: String { rawValue }
}

extension WorkOS.AgentBlueprint.PermissionsEnforcement {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "rbac": .rbac
            case "static": .`static`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rbac: "rbac"
        case .`static`: "static"
        case .other(let value): value
        }
    }
}

extension WorkOS.AgentBlueprint.AllowedAuthMethods {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api_key": .apiKey
            case "mcp": .mcp
            case "ema": .ema
            case "agent_registration": .agentRegistration
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .apiKey: "api_key"
        case .mcp: "mcp"
        case .ema: "ema"
        case .agentRegistration: "agent_registration"
        case .other(let value): value
        }
    }
}

extension WorkOS.AgentBlueprint.Connectors.ConnectionOwner {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .organization: "organization"
        case .other(let value): value
        }
    }
}

extension WorkOS.AgentBlueprint.Connectors {
    public enum ConnectionOwner: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case organization
        case other(String)
    }
}

extension WorkOS.AgentBlueprint.ScopedPermissions.InstanceTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "delegated": .delegated
            case "autonomous": .autonomous
            case "anonymous": .anonymous
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .delegated: "delegated"
        case .autonomous: "autonomous"
        case .anonymous: "anonymous"
        case .other(let value): value
        }
    }
}

extension WorkOS.AgentBlueprint.ScopedPermissions {
    public enum InstanceTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case delegated
        case autonomous
        case anonymous
        case other(String)
    }
}

extension WorkOS.AgentBlueprint.InvocableAs.InstanceTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "delegated": .delegated
            case "autonomous": .autonomous
            case "anonymous": .anonymous
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .delegated: "delegated"
        case .autonomous: "autonomous"
        case .anonymous: "anonymous"
        case .other(let value): value
        }
    }
}

extension WorkOS.AgentBlueprint.InvocableAs {
    public enum InstanceTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case delegated
        case autonomous
        case anonymous
        case other(String)
    }
}

extension WorkOS.AgentBlueprint {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentBlueprint = "agent_blueprint"
    }
}

extension WorkOS.AgentBlueprint {
    public enum PermissionsEnforcement: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rbac
        case `static`
        case other(String)
    }
}

extension WorkOS.AgentBlueprint {
    public enum AllowedAuthMethods: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case apiKey
        case mcp
        case ema
        case agentRegistration
        case other(String)
    }
}

extension WorkOS.AgentBlueprint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Connectors: Hashable, Sendable, JSON.Coded {
        public var slug: String
        public var connectionOwner: WorkOS.AgentBlueprint.Connectors.ConnectionOwner

        public init(slug: String, connectionOwner: WorkOS.AgentBlueprint.Connectors.ConnectionOwner) {
            self.slug = slug
            self.connectionOwner = connectionOwner
        }
    }
}

extension WorkOS.AgentBlueprint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScopedPermissions: Hashable, Sendable, JSON.Coded {
        public var slug: String
        public var instanceTypes: [WorkOS.AgentBlueprint.ScopedPermissions.InstanceTypes]

        public init(slug: String, instanceTypes: [WorkOS.AgentBlueprint.ScopedPermissions.InstanceTypes]) {
            self.slug = slug
            self.instanceTypes = instanceTypes
        }
    }
}

extension WorkOS.AgentBlueprint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvocableBy: Hashable, Sendable, JSON.Coded {
        public var roleSlugs: [String]
        public var organizationIds: [String]

        public init(roleSlugs: [String], organizationIds: [String]) {
            self.roleSlugs = roleSlugs
            self.organizationIds = organizationIds
        }
    }
}

extension WorkOS.AgentBlueprint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvocableAs: Hashable, Sendable, JSON.Coded {
        public var instanceTypes: [WorkOS.AgentBlueprint.InvocableAs.InstanceTypes]

        public init(instanceTypes: [WorkOS.AgentBlueprint.InvocableAs.InstanceTypes]) {
            self.instanceTypes = instanceTypes
        }
    }
}

extension WorkOS.AgentBlueprint {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionSettings: Hashable, Sendable, JSON.Coded {
        public var maxAgeSeconds: Int64
        public var accessTokenTtlSeconds: Int64
        public var refreshTokenTtlSeconds: Int64

        public init(maxAgeSeconds: Int64, accessTokenTtlSeconds: Int64, refreshTokenTtlSeconds: Int64) {
            self.maxAgeSeconds = maxAgeSeconds
            self.accessTokenTtlSeconds = accessTokenTtlSeconds
            self.refreshTokenTtlSeconds = refreshTokenTtlSeconds
        }
    }
}
