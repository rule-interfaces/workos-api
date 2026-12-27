import Coder_Macros
public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectedAccount: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.ConnectedAccount.Object
        public var id: String
        public var connectionRole: WorkOS.ConnectedAccount.ConnectionRole
        public var scopes: [String]
        public var state: WorkOS.ConnectedAccount.State
        public var createdAt: String
        public var updatedAt: String
        public var accountIdentifier: String?
        public var accountDisplayName: String?
        public var userId: String?
        public var organizationId: String?
        public var authMethod: WorkOS.ConnectedAccount.AuthMethod?
        @Named("api_key_last_4")
        public var apiKeyLast4: String?
        public var clientId: String?
        @Named("client_secret_last_4")
        public var clientSecretLast4: String?
        public var config: [String: String]?
        public var establishedByUserId: String?
        public var stateReason: WorkOS.ConnectedAccount.StateReason?
        public var warnings: [WorkOS.ConnectedAccount.Warnings]?

        public init(
            id: String,
            connectionRole: WorkOS.ConnectedAccount.ConnectionRole,
            scopes: [String],
            state: WorkOS.ConnectedAccount.State,
            createdAt: String,
            updatedAt: String,
            accountIdentifier: String? = nil,
            accountDisplayName: String? = nil,
            userId: String? = nil,
            organizationId: String? = nil,
            authMethod: WorkOS.ConnectedAccount.AuthMethod? = nil,
            apiKeyLast4: String? = nil,
            clientId: String? = nil,
            clientSecretLast4: String? = nil,
            config: [String: String]? = nil,
            establishedByUserId: String? = nil,
            stateReason: WorkOS.ConnectedAccount.StateReason? = nil,
            warnings: [WorkOS.ConnectedAccount.Warnings]? = nil
        ) {
            self.id = id
            self.connectionRole = connectionRole
            self.scopes = scopes
            self.state = state
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.accountIdentifier = accountIdentifier
            self.accountDisplayName = accountDisplayName
            self.userId = userId
            self.organizationId = organizationId
            self.authMethod = authMethod
            self.apiKeyLast4 = apiKeyLast4
            self.clientId = clientId
            self.clientSecretLast4 = clientSecretLast4
            self.config = config
            self.establishedByUserId = establishedByUserId
            self.stateReason = stateReason
            self.warnings = warnings
            self.object = .connectedAccount
        }

        private init(
            object: WorkOS.ConnectedAccount.Object,
            id: String,
            connectionRole: WorkOS.ConnectedAccount.ConnectionRole,
            scopes: [String],
            state: WorkOS.ConnectedAccount.State,
            createdAt: String,
            updatedAt: String,
            accountIdentifier: String?,
            accountDisplayName: String?,
            userId: String?,
            organizationId: String?,
            authMethod: WorkOS.ConnectedAccount.AuthMethod?,
            apiKeyLast4: String?,
            clientId: String?,
            clientSecretLast4: String?,
            config: [String: String]?,
            establishedByUserId: String?,
            stateReason: WorkOS.ConnectedAccount.StateReason?,
            warnings: [WorkOS.ConnectedAccount.Warnings]?
        ) {
            self.object = object
            self.id = id
            self.connectionRole = connectionRole
            self.scopes = scopes
            self.state = state
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.accountIdentifier = accountIdentifier
            self.accountDisplayName = accountDisplayName
            self.userId = userId
            self.organizationId = organizationId
            self.authMethod = authMethod
            self.apiKeyLast4 = apiKeyLast4
            self.clientId = clientId
            self.clientSecretLast4 = clientSecretLast4
            self.config = config
            self.establishedByUserId = establishedByUserId
            self.stateReason = stateReason
            self.warnings = warnings
        }
    }
}

extension WorkOS.ConnectedAccount.Object {
    public var description: String { rawValue }
}

extension WorkOS.ConnectedAccount.ConnectionRole {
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

extension WorkOS.ConnectedAccount.AuthMethod {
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

extension WorkOS.ConnectedAccount.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "connected": .connected
            case "needs_reauthorization": .needsReauthorization
            case "disconnected": .disconnected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .connected: "connected"
        case .needsReauthorization: "needs_reauthorization"
        case .disconnected: "disconnected"
        case .other(let value): value
        }
    }
}

extension WorkOS.ConnectedAccount.StateReason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "establishing_member_membership_ended": .establishingMemberMembershipEnded
            case "provider_endpoint_changed": .providerEndpointChanged
            case "client_rejected": .clientRejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .establishingMemberMembershipEnded: "establishing_member_membership_ended"
        case .providerEndpointChanged: "provider_endpoint_changed"
        case .clientRejected: "client_rejected"
        case .other(let value): value
        }
    }
}

extension WorkOS.ConnectedAccount.Warnings.Code {
    public var description: String { rawValue }
}

extension WorkOS.ConnectedAccount.Warnings {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case duplicateAccountDisplayName = "duplicate_account_display_name"
    }
}

extension WorkOS.ConnectedAccount {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connectedAccount = "connected_account"
    }
}

extension WorkOS.ConnectedAccount {
    public enum ConnectionRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case compatibility
        case standard
        case other(String)
    }
}

extension WorkOS.ConnectedAccount {
    public enum AuthMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oauth
        case apiKey
        case clientCredentials
        case other(String)
    }
}

extension WorkOS.ConnectedAccount {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case connected
        case needsReauthorization
        case disconnected
        case other(String)
    }
}

extension WorkOS.ConnectedAccount {
    public enum StateReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case establishingMemberMembershipEnded
        case providerEndpointChanged
        case clientRejected
        case other(String)
    }
}

extension WorkOS.ConnectedAccount {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Warnings: Hashable, Sendable, JSON.Coded {
        public let code: WorkOS.ConnectedAccount.Warnings.Code
        public var message: String

        public init(message: String) {
            self.message = message
            self.code = .duplicateAccountDisplayName
        }

        private init(code: WorkOS.ConnectedAccount.Warnings.Code, message: String) {
            self.code = code
            self.message = message
        }
    }
}
