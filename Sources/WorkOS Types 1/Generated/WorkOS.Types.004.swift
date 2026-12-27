public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClaimViewResponse: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var status: WorkOS.ClaimViewResponse.Status
        public var organizations: [WorkOS.ClaimViewResponse.Organizations]
        public var userCode: String?
        public var agentClient: WorkOS.ClaimViewResponse.AgentClient?
        public var resource: WorkOS.ClaimViewResponse.Resource?
        public var organization: WorkOS.ClaimViewResponse.Organization?
        public var agentProfiles: [WorkOS.ClaimViewResponse.AgentProfiles]?

        public init(
            id: String,
            status: WorkOS.ClaimViewResponse.Status,
            organizations: [WorkOS.ClaimViewResponse.Organizations],
            userCode: String? = nil,
            agentClient: WorkOS.ClaimViewResponse.AgentClient? = nil,
            resource: WorkOS.ClaimViewResponse.Resource? = nil,
            organization: WorkOS.ClaimViewResponse.Organization? = nil,
            agentProfiles: [WorkOS.ClaimViewResponse.AgentProfiles]? = nil
        ) {
            self.id = id
            self.status = status
            self.organizations = organizations
            self.userCode = userCode
            self.agentClient = agentClient
            self.resource = resource
            self.organization = organization
            self.agentProfiles = agentProfiles
        }
    }
}

extension WorkOS.ClaimViewResponse.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unverified": .unverified
            case "verified": .verified
            case "expired": .expired
            case "revoked": .revoked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unverified: "unverified"
        case .verified: "verified"
        case .expired: "expired"
        case .revoked: "revoked"
        case .other(let value): value
        }
    }
}

extension WorkOS.ClaimViewResponse.AgentProfiles.PermissionsEnforcement {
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

extension WorkOS.ClaimViewResponse.AgentProfiles {
    public enum PermissionsEnforcement: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rbac
        case `static`
        case other(String)
    }
}

extension WorkOS.ClaimViewResponse {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unverified
        case verified
        case expired
        case revoked
        case other(String)
    }
}

extension WorkOS.ClaimViewResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Organizations: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String

        public init(id: String, name: String) {
            self.id = id
            self.name = name
        }
    }
}

extension WorkOS.ClaimViewResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentClient: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String

        public init(id: String, name: String) {
            self.id = id
            self.name = name
        }
    }
}

extension WorkOS.ClaimViewResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Resource: Hashable, Sendable, JSON.Coded {
        public var uri: String

        public init(uri: String) {
            self.uri = uri
        }
    }
}

extension WorkOS.ClaimViewResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Organization: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String

        public init(id: String, name: String) {
            self.id = id
            self.name = name
        }
    }
}

extension WorkOS.ClaimViewResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentProfiles: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String
        public var permissionsEnforcement: WorkOS.ClaimViewResponse.AgentProfiles.PermissionsEnforcement
        public var permissions: [String]

        public init(id: String, name: String, permissionsEnforcement: WorkOS.ClaimViewResponse.AgentProfiles.PermissionsEnforcement, permissions: [String]) {
            self.id = id
            self.name = name
            self.permissionsEnforcement = permissionsEnforcement
            self.permissions = permissions
        }
    }
}
