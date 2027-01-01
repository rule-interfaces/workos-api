import Coder_Macros
public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataIntegrationsListResponse: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.DataIntegrationsListResponse.Object
        public var data: [WorkOS.DataIntegrationsListResponse.Data]

        public init(data: [WorkOS.DataIntegrationsListResponse.Data]) {
            self.data = data
            self.object = .list
        }

        private init(object: WorkOS.DataIntegrationsListResponse.Object, data: [WorkOS.DataIntegrationsListResponse.Data]) {
            self.object = object
            self.data = data
        }
    }
}

extension WorkOS.DataIntegrationsListResponse.Object {
    public var description: String { rawValue }
}

extension WorkOS.DataIntegrationsListResponse.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.DataIntegrationsListResponse.Data.AuthMethods {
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

extension WorkOS.DataIntegrationsListResponse.Data.ConnectionOwner {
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

extension WorkOS.DataIntegrationsListResponse.Data.Ownership {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "userland_user": .userlandUser
            case "organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .userlandUser: "userland_user"
        case .organization: "organization"
        case .other(let value): value
        }
    }
}

extension WorkOS.DataIntegrationsListResponse.Data.ConnectedAccount.Object {
    public var description: String { rawValue }
}

extension WorkOS.DataIntegrationsListResponse.Data.ConnectedAccount.ConnectionRole {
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

extension WorkOS.DataIntegrationsListResponse.Data.ConnectedAccount.AuthMethod {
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

extension WorkOS.DataIntegrationsListResponse.Data.ConnectedAccount.State {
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

extension WorkOS.DataIntegrationsListResponse.Data.ConnectedAccount.StateReason {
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

extension WorkOS.DataIntegrationsListResponse.Data.ConnectedAccount.Warnings.Code {
    public var description: String { rawValue }
}

extension WorkOS.DataIntegrationsListResponse.Data.ConnectedAccount.Warnings {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case duplicateAccountDisplayName = "duplicate_account_display_name"
    }
}

extension WorkOS.DataIntegrationsListResponse.Data.ConnectedAccount {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connectedAccount = "connected_account"
    }
}

extension WorkOS.DataIntegrationsListResponse.Data.ConnectedAccount {
    public enum ConnectionRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case compatibility
        case standard
        case other(String)
    }
}

extension WorkOS.DataIntegrationsListResponse.Data.ConnectedAccount {
    public enum AuthMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oauth
        case apiKey
        case clientCredentials
        case other(String)
    }
}

extension WorkOS.DataIntegrationsListResponse.Data.ConnectedAccount {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case connected
        case needsReauthorization
        case disconnected
        case other(String)
    }
}

extension WorkOS.DataIntegrationsListResponse.Data.ConnectedAccount {
    public enum StateReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case establishingMemberMembershipEnded
        case providerEndpointChanged
        case clientRejected
        case other(String)
    }
}

extension WorkOS.DataIntegrationsListResponse.Data.ConnectedAccount {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Warnings: Hashable, Sendable, JSON.Coded {
        public let code: WorkOS.DataIntegrationsListResponse.Data.ConnectedAccount.Warnings.Code
        public var message: String

        public init(message: String) {
            self.message = message
            self.code = .duplicateAccountDisplayName
        }

        private init(code: WorkOS.DataIntegrationsListResponse.Data.ConnectedAccount.Warnings.Code, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension WorkOS.DataIntegrationsListResponse.Data.ConnectedAccounts.Object {
    public var description: String { rawValue }
}

extension WorkOS.DataIntegrationsListResponse.Data.ConnectedAccounts.ConnectionRole {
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

extension WorkOS.DataIntegrationsListResponse.Data.ConnectedAccounts.AuthMethod {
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

extension WorkOS.DataIntegrationsListResponse.Data.ConnectedAccounts.State {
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

extension WorkOS.DataIntegrationsListResponse.Data.ConnectedAccounts.StateReason {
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

extension WorkOS.DataIntegrationsListResponse.Data.ConnectedAccounts.Warnings.Code {
    public var description: String { rawValue }
}

extension WorkOS.DataIntegrationsListResponse.Data.ConnectedAccounts.Warnings {
    public enum Code: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case duplicateAccountDisplayName = "duplicate_account_display_name"
    }
}

extension WorkOS.DataIntegrationsListResponse.Data.ConnectedAccounts {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connectedAccount = "connected_account"
    }
}

extension WorkOS.DataIntegrationsListResponse.Data.ConnectedAccounts {
    public enum ConnectionRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case compatibility
        case standard
        case other(String)
    }
}

extension WorkOS.DataIntegrationsListResponse.Data.ConnectedAccounts {
    public enum AuthMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oauth
        case apiKey
        case clientCredentials
        case other(String)
    }
}

extension WorkOS.DataIntegrationsListResponse.Data.ConnectedAccounts {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case connected
        case needsReauthorization
        case disconnected
        case other(String)
    }
}

extension WorkOS.DataIntegrationsListResponse.Data.ConnectedAccounts {
    public enum StateReason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case establishingMemberMembershipEnded
        case providerEndpointChanged
        case clientRejected
        case other(String)
    }
}

extension WorkOS.DataIntegrationsListResponse.Data.ConnectedAccounts {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Warnings: Hashable, Sendable, JSON.Coded {
        public let code: WorkOS.DataIntegrationsListResponse.Data.ConnectedAccounts.Warnings.Code
        public var message: String

        public init(message: String) {
            self.message = message
            self.code = .duplicateAccountDisplayName
        }

        private init(code: WorkOS.DataIntegrationsListResponse.Data.ConnectedAccounts.Warnings.Code, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension WorkOS.DataIntegrationsListResponse.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dataProvider = "data_provider"
    }
}

extension WorkOS.DataIntegrationsListResponse.Data {
    public enum AuthMethods: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oauth
        case apiKey
        case clientCredentials
        case other(String)
    }
}

extension WorkOS.DataIntegrationsListResponse.Data {
    public enum ConnectionOwner: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case organization
        case other(String)
    }
}

extension WorkOS.DataIntegrationsListResponse.Data {
    public enum Ownership: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case userlandUser
        case organization
        case other(String)
    }
}

extension WorkOS.DataIntegrationsListResponse.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectedAccount: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.DataIntegrationsListResponse.Data.ConnectedAccount.Object
        public var id: String
        public var connectionRole: WorkOS.DataIntegrationsListResponse.Data.ConnectedAccount.ConnectionRole
        public var scopes: [String]
        public var state: WorkOS.DataIntegrationsListResponse.Data.ConnectedAccount.State
        @Named("created_at")
        public var createdAt2: String
        @Named("updated_at")
        public var updatedAt2: String
        @Named("createdAt")
        public var createdAt: String
        @Named("updatedAt")
        public var updatedAt: String
        public var accountIdentifier: String?
        public var accountDisplayName: String?
        public var userId: String?
        @Named("organization_id")
        public var organizationId2: String?
        public var authMethod: WorkOS.DataIntegrationsListResponse.Data.ConnectedAccount.AuthMethod?
        @Named("api_key_last_4")
        public var apiKeyLast4: String?
        public var clientId: String?
        @Named("client_secret_last_4")
        public var clientSecretLast4: String?
        public var config: [String: String]?
        public var establishedByUserId: String?
        public var stateReason: WorkOS.DataIntegrationsListResponse.Data.ConnectedAccount.StateReason?
        public var warnings: [WorkOS.DataIntegrationsListResponse.Data.ConnectedAccount.Warnings]?
        @Named("userlandUserId")
        public var userlandUserId: String?
        @Named("organizationId")
        public var organizationId: String?

        public init(
            id: String,
            connectionRole: WorkOS.DataIntegrationsListResponse.Data.ConnectedAccount.ConnectionRole,
            scopes: [String],
            state: WorkOS.DataIntegrationsListResponse.Data.ConnectedAccount.State,
            createdAt2: String,
            updatedAt2: String,
            createdAt: String,
            updatedAt: String,
            accountIdentifier: String? = nil,
            accountDisplayName: String? = nil,
            userId: String? = nil,
            organizationId2: String? = nil,
            authMethod: WorkOS.DataIntegrationsListResponse.Data.ConnectedAccount.AuthMethod? = nil,
            apiKeyLast4: String? = nil,
            clientId: String? = nil,
            clientSecretLast4: String? = nil,
            config: [String: String]? = nil,
            establishedByUserId: String? = nil,
            stateReason: WorkOS.DataIntegrationsListResponse.Data.ConnectedAccount.StateReason? = nil,
            warnings: [WorkOS.DataIntegrationsListResponse.Data.ConnectedAccount.Warnings]? = nil,
            userlandUserId: String? = nil,
            organizationId: String? = nil
        ) {
            self.id = id
            self.connectionRole = connectionRole
            self.scopes = scopes
            self.state = state
            self.createdAt2 = createdAt2
            self.updatedAt2 = updatedAt2
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.accountIdentifier = accountIdentifier
            self.accountDisplayName = accountDisplayName
            self.userId = userId
            self.organizationId2 = organizationId2
            self.authMethod = authMethod
            self.apiKeyLast4 = apiKeyLast4
            self.clientId = clientId
            self.clientSecretLast4 = clientSecretLast4
            self.config = config
            self.establishedByUserId = establishedByUserId
            self.stateReason = stateReason
            self.warnings = warnings
            self.userlandUserId = userlandUserId
            self.organizationId = organizationId
            self.object = .connectedAccount
        }

        private init(
            object: WorkOS.DataIntegrationsListResponse.Data.ConnectedAccount.Object,
            id: String,
            connectionRole: WorkOS.DataIntegrationsListResponse.Data.ConnectedAccount.ConnectionRole,
            scopes: [String],
            state: WorkOS.DataIntegrationsListResponse.Data.ConnectedAccount.State,
            createdAt2: String,
            updatedAt2: String,
            createdAt: String,
            updatedAt: String,
            accountIdentifier: String?,
            accountDisplayName: String?,
            userId: String?,
            organizationId2: String?,
            authMethod: WorkOS.DataIntegrationsListResponse.Data.ConnectedAccount.AuthMethod?,
            apiKeyLast4: String?,
            clientId: String?,
            clientSecretLast4: String?,
            config: [String: String]?,
            establishedByUserId: String?,
            stateReason: WorkOS.DataIntegrationsListResponse.Data.ConnectedAccount.StateReason?,
            warnings: [WorkOS.DataIntegrationsListResponse.Data.ConnectedAccount.Warnings]?,
            userlandUserId: String?,
            organizationId: String?
        ) {
            self.object = object
            self.id = id
            self.connectionRole = connectionRole
            self.scopes = scopes
            self.state = state
            self.createdAt2 = createdAt2
            self.updatedAt2 = updatedAt2
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.accountIdentifier = accountIdentifier
            self.accountDisplayName = accountDisplayName
            self.userId = userId
            self.organizationId2 = organizationId2
            self.authMethod = authMethod
            self.apiKeyLast4 = apiKeyLast4
            self.clientId = clientId
            self.clientSecretLast4 = clientSecretLast4
            self.config = config
            self.establishedByUserId = establishedByUserId
            self.stateReason = stateReason
            self.warnings = warnings
            self.userlandUserId = userlandUserId
            self.organizationId = organizationId
        }
    }
}

extension WorkOS.DataIntegrationsListResponse.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectedAccounts: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.DataIntegrationsListResponse.Data.ConnectedAccounts.Object
        public var id: String
        public var connectionRole: WorkOS.DataIntegrationsListResponse.Data.ConnectedAccounts.ConnectionRole
        public var scopes: [String]
        public var state: WorkOS.DataIntegrationsListResponse.Data.ConnectedAccounts.State
        @Named("created_at")
        public var createdAt2: String
        @Named("updated_at")
        public var updatedAt2: String
        @Named("createdAt")
        public var createdAt: String
        @Named("updatedAt")
        public var updatedAt: String
        public var accountIdentifier: String?
        public var accountDisplayName: String?
        public var userId: String?
        @Named("organization_id")
        public var organizationId2: String?
        public var authMethod: WorkOS.DataIntegrationsListResponse.Data.ConnectedAccounts.AuthMethod?
        @Named("api_key_last_4")
        public var apiKeyLast4: String?
        public var clientId: String?
        @Named("client_secret_last_4")
        public var clientSecretLast4: String?
        public var config: [String: String]?
        public var establishedByUserId: String?
        public var stateReason: WorkOS.DataIntegrationsListResponse.Data.ConnectedAccounts.StateReason?
        public var warnings: [WorkOS.DataIntegrationsListResponse.Data.ConnectedAccounts.Warnings]?
        @Named("userlandUserId")
        public var userlandUserId: String?
        @Named("organizationId")
        public var organizationId: String?

        public init(
            id: String,
            connectionRole: WorkOS.DataIntegrationsListResponse.Data.ConnectedAccounts.ConnectionRole,
            scopes: [String],
            state: WorkOS.DataIntegrationsListResponse.Data.ConnectedAccounts.State,
            createdAt2: String,
            updatedAt2: String,
            createdAt: String,
            updatedAt: String,
            accountIdentifier: String? = nil,
            accountDisplayName: String? = nil,
            userId: String? = nil,
            organizationId2: String? = nil,
            authMethod: WorkOS.DataIntegrationsListResponse.Data.ConnectedAccounts.AuthMethod? = nil,
            apiKeyLast4: String? = nil,
            clientId: String? = nil,
            clientSecretLast4: String? = nil,
            config: [String: String]? = nil,
            establishedByUserId: String? = nil,
            stateReason: WorkOS.DataIntegrationsListResponse.Data.ConnectedAccounts.StateReason? = nil,
            warnings: [WorkOS.DataIntegrationsListResponse.Data.ConnectedAccounts.Warnings]? = nil,
            userlandUserId: String? = nil,
            organizationId: String? = nil
        ) {
            self.id = id
            self.connectionRole = connectionRole
            self.scopes = scopes
            self.state = state
            self.createdAt2 = createdAt2
            self.updatedAt2 = updatedAt2
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.accountIdentifier = accountIdentifier
            self.accountDisplayName = accountDisplayName
            self.userId = userId
            self.organizationId2 = organizationId2
            self.authMethod = authMethod
            self.apiKeyLast4 = apiKeyLast4
            self.clientId = clientId
            self.clientSecretLast4 = clientSecretLast4
            self.config = config
            self.establishedByUserId = establishedByUserId
            self.stateReason = stateReason
            self.warnings = warnings
            self.userlandUserId = userlandUserId
            self.organizationId = organizationId
            self.object = .connectedAccount
        }

        private init(
            object: WorkOS.DataIntegrationsListResponse.Data.ConnectedAccounts.Object,
            id: String,
            connectionRole: WorkOS.DataIntegrationsListResponse.Data.ConnectedAccounts.ConnectionRole,
            scopes: [String],
            state: WorkOS.DataIntegrationsListResponse.Data.ConnectedAccounts.State,
            createdAt2: String,
            updatedAt2: String,
            createdAt: String,
            updatedAt: String,
            accountIdentifier: String?,
            accountDisplayName: String?,
            userId: String?,
            organizationId2: String?,
            authMethod: WorkOS.DataIntegrationsListResponse.Data.ConnectedAccounts.AuthMethod?,
            apiKeyLast4: String?,
            clientId: String?,
            clientSecretLast4: String?,
            config: [String: String]?,
            establishedByUserId: String?,
            stateReason: WorkOS.DataIntegrationsListResponse.Data.ConnectedAccounts.StateReason?,
            warnings: [WorkOS.DataIntegrationsListResponse.Data.ConnectedAccounts.Warnings]?,
            userlandUserId: String?,
            organizationId: String?
        ) {
            self.object = object
            self.id = id
            self.connectionRole = connectionRole
            self.scopes = scopes
            self.state = state
            self.createdAt2 = createdAt2
            self.updatedAt2 = updatedAt2
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.accountIdentifier = accountIdentifier
            self.accountDisplayName = accountDisplayName
            self.userId = userId
            self.organizationId2 = organizationId2
            self.authMethod = authMethod
            self.apiKeyLast4 = apiKeyLast4
            self.clientId = clientId
            self.clientSecretLast4 = clientSecretLast4
            self.config = config
            self.establishedByUserId = establishedByUserId
            self.stateReason = stateReason
            self.warnings = warnings
            self.userlandUserId = userlandUserId
            self.organizationId = organizationId
        }
    }
}

extension WorkOS.DataIntegrationsListResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension WorkOS.DataIntegrationsListResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.DataIntegrationsListResponse.Data.Object
        public var id: String
        public var name: String
        public var slug: String
        @Named("integration_type")
        public var integrationType2: String
        @Named("credentials_type")
        public var credentialsType2: String
        public var connectionOwner: WorkOS.DataIntegrationsListResponse.Data.ConnectionOwner
        public var ownership: WorkOS.DataIntegrationsListResponse.Data.Ownership
        @Named("created_at")
        public var createdAt2: String
        @Named("updated_at")
        public var updatedAt2: String
        @Named("integrationType")
        public var integrationType: String
        @Named("credentialsType")
        public var credentialsType: String
        @Named("createdAt")
        public var createdAt: String
        @Named("updatedAt")
        public var updatedAt: String
        public var connectedAccounts: [WorkOS.DataIntegrationsListResponse.Data.ConnectedAccounts]
        public var description: String?
        public var scopes: [String]?
        public var authMethods: [WorkOS.DataIntegrationsListResponse.Data.AuthMethods]?
        public var connectedAccount: WorkOS.DataIntegrationsListResponse.Data.ConnectedAccount?

        @inline(never)
        public init(
            id: String,
            name: String,
            slug: String,
            integrationType2: String,
            credentialsType2: String,
            connectionOwner: WorkOS.DataIntegrationsListResponse.Data.ConnectionOwner,
            ownership: WorkOS.DataIntegrationsListResponse.Data.Ownership,
            createdAt2: String,
            updatedAt2: String,
            integrationType: String,
            credentialsType: String,
            createdAt: String,
            updatedAt: String,
            connectedAccounts: [WorkOS.DataIntegrationsListResponse.Data.ConnectedAccounts],
            description: String? = nil,
            scopes: [String]? = nil,
            authMethods: [WorkOS.DataIntegrationsListResponse.Data.AuthMethods]? = nil,
            connectedAccount: WorkOS.DataIntegrationsListResponse.Data.ConnectedAccount? = nil
        ) {
            self.id = id
            self.name = name
            self.slug = slug
            self.integrationType2 = integrationType2
            self.credentialsType2 = credentialsType2
            self.connectionOwner = connectionOwner
            self.ownership = ownership
            self.createdAt2 = createdAt2
            self.updatedAt2 = updatedAt2
            self.integrationType = integrationType
            self.credentialsType = credentialsType
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.connectedAccounts = connectedAccounts
            self.description = description
            self.scopes = scopes
            self.authMethods = authMethods
            self.connectedAccount = connectedAccount
            self.object = .dataProvider
        }

        private init(
            object: WorkOS.DataIntegrationsListResponse.Data.Object,
            id: String,
            name: String,
            slug: String,
            integrationType2: String,
            credentialsType2: String,
            connectionOwner: WorkOS.DataIntegrationsListResponse.Data.ConnectionOwner,
            ownership: WorkOS.DataIntegrationsListResponse.Data.Ownership,
            createdAt2: String,
            updatedAt2: String,
            integrationType: String,
            credentialsType: String,
            createdAt: String,
            updatedAt: String,
            connectedAccounts: [WorkOS.DataIntegrationsListResponse.Data.ConnectedAccounts],
            description: String?,
            scopes: [String]?,
            authMethods: [WorkOS.DataIntegrationsListResponse.Data.AuthMethods]?,
            connectedAccount: WorkOS.DataIntegrationsListResponse.Data.ConnectedAccount?
        ) {
            self.object = object
            self.id = id
            self.name = name
            self.slug = slug
            self.integrationType2 = integrationType2
            self.credentialsType2 = credentialsType2
            self.connectionOwner = connectionOwner
            self.ownership = ownership
            self.createdAt2 = createdAt2
            self.updatedAt2 = updatedAt2
            self.integrationType = integrationType
            self.credentialsType = credentialsType
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.connectedAccounts = connectedAccounts
            self.description = description
            self.scopes = scopes
            self.authMethods = authMethods
            self.connectedAccount = connectedAccount
        }
    }
}
