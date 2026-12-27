public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataIntegration: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.DataIntegration.Object
        public var id: String
        public var slug: String
        public var integrationType: String
        public var ownership: WorkOS.DataIntegration.Ownership
        public var enabled: Bool
        public var state: WorkOS.DataIntegration.State
        public var redirectUri: String
        public var authMethods: [WorkOS.DataIntegration.AuthMethods]
        public var config: [String: String]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var organizationId: String?
        public var description: String?
        public var scopes: [String]?
        public var credentials: WorkOS.DataIntegration.Credentials?
        public var installation: WorkOS.DataIntegration.Installation?
        public var customProvider: WorkOS.DataIntegration.CustomProvider?

        public init(
            id: String,
            slug: String,
            integrationType: String,
            ownership: WorkOS.DataIntegration.Ownership,
            enabled: Bool,
            state: WorkOS.DataIntegration.State,
            redirectUri: String,
            authMethods: [WorkOS.DataIntegration.AuthMethods],
            config: [String: String],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            organizationId: String? = nil,
            description: String? = nil,
            scopes: [String]? = nil,
            credentials: WorkOS.DataIntegration.Credentials? = nil,
            installation: WorkOS.DataIntegration.Installation? = nil,
            customProvider: WorkOS.DataIntegration.CustomProvider? = nil
        ) {
            self.id = id
            self.slug = slug
            self.integrationType = integrationType
            self.ownership = ownership
            self.enabled = enabled
            self.state = state
            self.redirectUri = redirectUri
            self.authMethods = authMethods
            self.config = config
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.organizationId = organizationId
            self.description = description
            self.scopes = scopes
            self.credentials = credentials
            self.installation = installation
            self.customProvider = customProvider
            self.object = .dataIntegration
        }

        private init(
            object: WorkOS.DataIntegration.Object,
            id: String,
            slug: String,
            integrationType: String,
            ownership: WorkOS.DataIntegration.Ownership,
            enabled: Bool,
            state: WorkOS.DataIntegration.State,
            redirectUri: String,
            authMethods: [WorkOS.DataIntegration.AuthMethods],
            config: [String: String],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            organizationId: String?,
            description: String?,
            scopes: [String]?,
            credentials: WorkOS.DataIntegration.Credentials?,
            installation: WorkOS.DataIntegration.Installation?,
            customProvider: WorkOS.DataIntegration.CustomProvider?
        ) {
            self.object = object
            self.id = id
            self.slug = slug
            self.integrationType = integrationType
            self.ownership = ownership
            self.enabled = enabled
            self.state = state
            self.redirectUri = redirectUri
            self.authMethods = authMethods
            self.config = config
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.organizationId = organizationId
            self.description = description
            self.scopes = scopes
            self.credentials = credentials
            self.installation = installation
            self.customProvider = customProvider
        }
    }
}

extension WorkOS.DataIntegration.Object {
    public var description: String { rawValue }
}

extension WorkOS.DataIntegration.Ownership {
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

extension WorkOS.DataIntegration.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "valid": .valid
            case "invalid": .invalid
            case "requested": .requested
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .valid: "valid"
        case .invalid: "invalid"
        case .requested: "requested"
        case .other(let value): value
        }
    }
}

extension WorkOS.DataIntegration.AuthMethods {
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

extension WorkOS.DataIntegration.Credentials.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "custom": .custom
            case "organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .custom: "custom"
        case .organization: "organization"
        case .other(let value): value
        }
    }
}

extension WorkOS.DataIntegration.Credentials {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case custom
        case organization
        case other(String)
    }
}

extension WorkOS.DataIntegration.Installation.ConnectionRole {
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

extension WorkOS.DataIntegration.Installation {
    public enum ConnectionRole: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case compatibility
        case standard
        case other(String)
    }
}

extension WorkOS.DataIntegration.CustomProvider.AuthenticateVia {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "request_body": .requestBody
            case "basic_auth_header": .basicAuthHeader
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .requestBody: "request_body"
        case .basicAuthHeader: "basic_auth_header"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension WorkOS.DataIntegration.CustomProvider {
    public enum AuthenticateVia: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case requestBody
        case basicAuthHeader
        case none
        case other(String)
    }
}

extension WorkOS.DataIntegration {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dataIntegration = "data_integration"
    }
}

extension WorkOS.DataIntegration {
    public enum Ownership: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case organization
        case other(String)
    }
}

extension WorkOS.DataIntegration {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case valid
        case invalid
        case requested
        case other(String)
    }
}

extension WorkOS.DataIntegration {
    public enum AuthMethods: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oauth
        case apiKey
        case clientCredentials
        case other(String)
    }
}

extension WorkOS.DataIntegration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Credentials: Hashable, Sendable, JSON.Coded {
        public var type: WorkOS.DataIntegration.Credentials.TypeValue
        public var clientId: String?
        public var redactedClientSecret: String?

        public init(type: WorkOS.DataIntegration.Credentials.TypeValue, clientId: String? = nil, redactedClientSecret: String? = nil) {
            self.type = type
            self.clientId = clientId
            self.redactedClientSecret = redactedClientSecret
        }
    }
}

extension WorkOS.DataIntegration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Installation: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var connectionRole: WorkOS.DataIntegration.Installation.ConnectionRole
        public var accountIdentifier: String?
        public var accountDisplayName: String?
        public var userId: String?
        public var organizationId: String?
        @Named("api_key_last_4")
        public var apiKeyLast4: String?

        public init(
            id: String,
            connectionRole: WorkOS.DataIntegration.Installation.ConnectionRole,
            accountIdentifier: String? = nil,
            accountDisplayName: String? = nil,
            userId: String? = nil,
            organizationId: String? = nil,
            apiKeyLast4: String? = nil
        ) {
            self.id = id
            self.connectionRole = connectionRole
            self.accountIdentifier = accountIdentifier
            self.accountDisplayName = accountDisplayName
            self.userId = userId
            self.organizationId = organizationId
            self.apiKeyLast4 = apiKeyLast4
        }
    }
}

extension WorkOS.DataIntegration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomProvider: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var pkceEnabled: Bool
        public var requestScopeSeparator: String
        public var scopesRequired: Bool
        public var clientSecretRequired: Bool
        public var additionalAuthorizationParameters: [String: String]
        public var tokenBodyContentType: String
        public var authenticateVia: WorkOS.DataIntegration.CustomProvider.AuthenticateVia
        public var authorizationUrl: String?
        public var tokenUrl: String?
        public var refreshTokenUrl: String?

        public init(
            name: String,
            pkceEnabled: Bool,
            requestScopeSeparator: String,
            scopesRequired: Bool,
            clientSecretRequired: Bool,
            additionalAuthorizationParameters: [String: String],
            tokenBodyContentType: String,
            authenticateVia: WorkOS.DataIntegration.CustomProvider.AuthenticateVia,
            authorizationUrl: String? = nil,
            tokenUrl: String? = nil,
            refreshTokenUrl: String? = nil
        ) {
            self.name = name
            self.pkceEnabled = pkceEnabled
            self.requestScopeSeparator = requestScopeSeparator
            self.scopesRequired = scopesRequired
            self.clientSecretRequired = clientSecretRequired
            self.additionalAuthorizationParameters = additionalAuthorizationParameters
            self.tokenBodyContentType = tokenBodyContentType
            self.authenticateVia = authenticateVia
            self.authorizationUrl = authorizationUrl
            self.tokenUrl = tokenUrl
            self.refreshTokenUrl = refreshTokenUrl
        }
    }
}
