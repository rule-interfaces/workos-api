public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PipesConnectedAccount: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.PipesConnectedAccount.Object
        public var id: String
        public var dataIntegrationId: String
        public var providerSlug: String
        public var scopes: [String]
        public var state: WorkOS.PipesConnectedAccount.State
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var connectionRole: WorkOS.PipesConnectedAccount.ConnectionRole?
        public var accountIdentifier: String?
        public var accountDisplayName: String?
        public var userId: String?
        public var organizationId: String?
        public var authMethod: WorkOS.PipesConnectedAccount.AuthMethod?
        @Named("api_key_last_4")
        public var apiKeyLast4: String?
        public var establishedByUserId: String?
        public var stateReason: WorkOS.PipesConnectedAccount.StateReason?

        public init(
            id: String,
            dataIntegrationId: String,
            providerSlug: String,
            scopes: [String],
            state: WorkOS.PipesConnectedAccount.State,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            connectionRole: WorkOS.PipesConnectedAccount.ConnectionRole? = nil,
            accountIdentifier: String? = nil,
            accountDisplayName: String? = nil,
            userId: String? = nil,
            organizationId: String? = nil,
            authMethod: WorkOS.PipesConnectedAccount.AuthMethod? = nil,
            apiKeyLast4: String? = nil,
            establishedByUserId: String? = nil,
            stateReason: WorkOS.PipesConnectedAccount.StateReason? = nil
        ) {
            self.id = id
            self.dataIntegrationId = dataIntegrationId
            self.providerSlug = providerSlug
            self.scopes = scopes
            self.state = state
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.connectionRole = connectionRole
            self.accountIdentifier = accountIdentifier
            self.accountDisplayName = accountDisplayName
            self.userId = userId
            self.organizationId = organizationId
            self.authMethod = authMethod
            self.apiKeyLast4 = apiKeyLast4
            self.establishedByUserId = establishedByUserId
            self.stateReason = stateReason
            self.object = .connectedAccount
        }

        private init(
            object: WorkOS.PipesConnectedAccount.Object,
            id: String,
            dataIntegrationId: String,
            providerSlug: String,
            scopes: [String],
            state: WorkOS.PipesConnectedAccount.State,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            connectionRole: WorkOS.PipesConnectedAccount.ConnectionRole?,
            accountIdentifier: String?,
            accountDisplayName: String?,
            userId: String?,
            organizationId: String?,
            authMethod: WorkOS.PipesConnectedAccount.AuthMethod?,
            apiKeyLast4: String?,
            establishedByUserId: String?,
            stateReason: WorkOS.PipesConnectedAccount.StateReason?
        ) {
            self.object = object
            self.id = id
            self.dataIntegrationId = dataIntegrationId
            self.providerSlug = providerSlug
            self.scopes = scopes
            self.state = state
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.connectionRole = connectionRole
            self.accountIdentifier = accountIdentifier
            self.accountDisplayName = accountDisplayName
            self.userId = userId
            self.organizationId = organizationId
            self.authMethod = authMethod
            self.apiKeyLast4 = apiKeyLast4
            self.establishedByUserId = establishedByUserId
            self.stateReason = stateReason
        }
    }
}

extension WorkOS.PipesConnectedAccount.Object {
    public var description: String { rawValue }
}

extension WorkOS.PipesConnectedAccount.ConnectionRole {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "compatibility": .compatibility
            case "standard": .standard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .compatibility: "compatibility"
        case .standard: "standard"
        case .other(let value): value
        }
    }
}

extension WorkOS.PipesConnectedAccount.AuthMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "oauth": .oauth
            case "api_key": .apiKey
            case "client_credentials": .clientCredentials
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oauth: "oauth"
        case .apiKey: "api_key"
        case .clientCredentials: "client_credentials"
        case .other(let value): value
        }
    }
}

extension WorkOS.PipesConnectedAccount.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "connected": .connected
            case "needs_reauthorization": .needsReauthorization
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .connected: "connected"
        case .needsReauthorization: "needs_reauthorization"
        case .other(let value): value
        }
    }
}

extension WorkOS.PipesConnectedAccount.StateReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "establishing_member_membership_ended": .establishingMemberMembershipEnded
            case "client_rejected": .clientRejected
            case "provider_endpoint_changed": .providerEndpointChanged
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .establishingMemberMembershipEnded: "establishing_member_membership_ended"
        case .clientRejected: "client_rejected"
        case .providerEndpointChanged: "provider_endpoint_changed"
        case .other(let value): value
        }
    }
}

extension WorkOS.PipesConnectedAccount {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connectedAccount = "connected_account"
    }
}

extension WorkOS.PipesConnectedAccount {
    public enum ConnectionRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case compatibility
        case standard
        case other(String)
    }
}

extension WorkOS.PipesConnectedAccount {
    public enum AuthMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oauth
        case apiKey
        case clientCredentials
        case other(String)
    }
}

extension WorkOS.PipesConnectedAccount {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case connected
        case needsReauthorization
        case other(String)
    }
}

extension WorkOS.PipesConnectedAccount {
    public enum StateReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case establishingMemberMembershipEnded
        case clientRejected
        case providerEndpointChanged
        case other(String)
    }
}
