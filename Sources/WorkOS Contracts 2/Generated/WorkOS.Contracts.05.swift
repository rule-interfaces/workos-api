public import Coder
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DataIntegrations: DataIntegrations.Interface, Sendable {
        public protocol Interface {
            var finish: WorkOSContracts2.DataIntegrations.Finish { get }
            var apiKey: WorkOSContracts2.DataIntegrations.ApiKey { get }
            var clientCredentials: WorkOSContracts2.DataIntegrations.ClientCredentials { get }
            var organization: WorkOSContracts2.DataIntegrations.Organization { get }
            func list(_ query: WorkOSContracts2.DataIntegrations.Request.ListQuery) async throws(WorkOS.Failure) -> WorkOS.DataIntegrationList
            func create(_ request: WorkOSContracts2.DataIntegrations.Request.Create) async throws(WorkOS.Failure) -> WorkOS.DataIntegration
            func get(slug: String, _ query: WorkOSContracts2.DataIntegrations.Request.GetQuery) async throws(WorkOS.Failure) -> WorkOS.DataIntegration
            func update(
                slug: String,
                _ query: WorkOSContracts2.DataIntegrations.Request.UpdateQuery,
                _ request: WorkOSContracts2.DataIntegrations.Request.Update
            ) async throws(WorkOS.Failure) -> WorkOS.DataIntegration
            func delete(slug: String, _ query: WorkOSContracts2.DataIntegrations.Request.DeleteQuery) async throws(WorkOS.Failure)
            func authorize(slug: String, _ request: WorkOSContracts2.DataIntegrations.Request.Authorize) async throws(WorkOS.Failure) -> WorkOS.DataIntegrationAuthorizeUrlResponse
            func credentials(slug: String, _ request: WorkOSContracts2.DataIntegrations.Request.Credentials) async throws(WorkOS.Failure) -> WorkOS.DataIntegrationCredentialsResponse
            func token(slug: String, _ request: WorkOSContracts2.DataIntegrations.Request.Token) async throws(WorkOS.Failure) -> WorkOS.DataIntegrationAccessTokenResponse
        }
    }
}

extension WorkOSContracts2.DataIntegrations: HTTP.Interface {}

extension WorkOSContracts2.DataIntegrations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "data-integrations"
        HTTP.Query.form(WorkOSContracts2.DataIntegrations.Request.ListQuery.self)
    }
}

extension WorkOSContracts2.DataIntegrations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "data-integrations"
        HTTP.Body.json(WorkOSContracts2.DataIntegrations.Request.Create.self)
    }
}

extension WorkOSContracts2.DataIntegrations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "data-integrations"
        \.slug
        HTTP.Query.form(WorkOSContracts2.DataIntegrations.Request.GetQuery.self)
    }
}

extension WorkOSContracts2.DataIntegrations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "data-integrations"
        \.slug
        HTTP.Query.form(WorkOSContracts2.DataIntegrations.Request.UpdateQuery.self)
        HTTP.Body.json(WorkOSContracts2.DataIntegrations.Request.Update.self)
    }
}

extension WorkOSContracts2.DataIntegrations.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "data-integrations"
        \.slug
        HTTP.Query.form(WorkOSContracts2.DataIntegrations.Request.DeleteQuery.self)
    }
}

extension WorkOSContracts2.DataIntegrations.Authorize: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "data-integrations"
        \.slug
        "authorize"
        HTTP.Body.json(WorkOSContracts2.DataIntegrations.Request.Authorize.self)
    }
}

extension WorkOSContracts2.DataIntegrations.Credentials: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "data-integrations"
        \.slug
        "credentials"
        HTTP.Body.json(WorkOSContracts2.DataIntegrations.Request.Credentials.self)
    }
}

extension WorkOSContracts2.DataIntegrations.Token: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "data-integrations"
        \.slug
        "token"
        HTTP.Body.json(WorkOSContracts2.DataIntegrations.Request.Token.self)
    }
}

extension WorkOSContracts2.DataIntegrations {
    public enum Request {}
}

extension WorkOSContracts2.DataIntegrations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var before: String?
        public var after: String?
        public var limit: Int64?
        public var order: WorkOSContracts2.DataIntegrations.Request.ListQuery.Order?
        public var ownership: WorkOSContracts2.DataIntegrations.Request.ListQuery.Ownership?
        public var organizationId: String?

        public init(
            before: String? = nil,
            after: String? = nil,
            limit: Int64? = nil,
            order: WorkOSContracts2.DataIntegrations.Request.ListQuery.Order? = nil,
            ownership: WorkOSContracts2.DataIntegrations.Request.ListQuery.Ownership? = nil,
            organizationId: String? = nil
        ) {
            self.before = before
            self.after = after
            self.limit = limit
            self.order = order
            self.ownership = ownership
            self.organizationId = organizationId
        }
    }
}

extension WorkOSContracts2.DataIntegrations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var provider: String
        public var ownership: WorkOSContracts2.DataIntegrations.Request.Create.Ownership?
        public var description: String?
        public var enabled: Bool?
        public var scopes: [String]?
        public var authMethods: [WorkOSContracts2.DataIntegrations.Request.Create.AuthMethods]?
        public var config: [String: String]?
        public var credentials: WorkOS.DataIntegrationCredentialsInput?
        public var apiKey: WorkOS.ApiKeyInstallation?
        public var customProvider: WorkOS.CustomProviderDefinition?
        public var organizationId: String?

        public init(
            provider: String,
            ownership: WorkOSContracts2.DataIntegrations.Request.Create.Ownership? = nil,
            description: String? = nil,
            enabled: Bool? = nil,
            scopes: [String]? = nil,
            authMethods: [WorkOSContracts2.DataIntegrations.Request.Create.AuthMethods]? = nil,
            config: [String: String]? = nil,
            credentials: WorkOS.DataIntegrationCredentialsInput? = nil,
            apiKey: WorkOS.ApiKeyInstallation? = nil,
            customProvider: WorkOS.CustomProviderDefinition? = nil,
            organizationId: String? = nil
        ) {
            self.provider = provider
            self.ownership = ownership
            self.description = description
            self.enabled = enabled
            self.scopes = scopes
            self.authMethods = authMethods
            self.config = config
            self.credentials = credentials
            self.apiKey = apiKey
            self.customProvider = customProvider
            self.organizationId = organizationId
        }
    }
}

extension WorkOSContracts2.DataIntegrations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var organizationId: String?

        public init(organizationId: String? = nil) {
            self.organizationId = organizationId
        }
    }
}

extension WorkOSContracts2.DataIntegrations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var organizationId: String?

        public init(organizationId: String? = nil) {
            self.organizationId = organizationId
        }
    }
}

extension WorkOSContracts2.DataIntegrations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var enabled: Bool?
        public var scopes: [String]?
        public var credentials: WorkOS.DataIntegrationCredentialsInput?
        public var apiKey: WorkOS.ApiKeyInstallation?
        public var customProvider: WorkOS.UpdateCustomProviderDefinition?

        public init(
            description: String? = nil,
            enabled: Bool? = nil,
            scopes: [String]? = nil,
            credentials: WorkOS.DataIntegrationCredentialsInput? = nil,
            apiKey: WorkOS.ApiKeyInstallation? = nil,
            customProvider: WorkOS.UpdateCustomProviderDefinition? = nil
        ) {
            self.description = description
            self.enabled = enabled
            self.scopes = scopes
            self.credentials = credentials
            self.apiKey = apiKey
            self.customProvider = customProvider
        }
    }
}

extension WorkOSContracts2.DataIntegrations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var organizationId: String?

        public init(organizationId: String? = nil) {
            self.organizationId = organizationId
        }
    }
}

extension WorkOSContracts2.DataIntegrations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Authorize: Hashable, Sendable, JSON.Coded {
        public var userId: String
        public var accountDisplayName: String?
        public var organizationId: String?
        public var connectionOwner: WorkOSContracts2.DataIntegrations.Request.Authorize.ConnectionOwner?
        public var returnTo: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var codeChallenge: String?
        public var codeChallengeMethod: String?
        public var config: [String: String]?
        public var connectionIntent: WorkOSContracts2.DataIntegrations.Request.Authorize.ConnectionIntent?
        public var connectedAccountId: String?

        public init(
            userId: String,
            accountDisplayName: String? = nil,
            organizationId: String? = nil,
            connectionOwner: WorkOSContracts2.DataIntegrations.Request.Authorize.ConnectionOwner? = nil,
            returnTo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            codeChallenge: String? = nil,
            codeChallengeMethod: String? = nil,
            config: [String: String]? = nil,
            connectionIntent: WorkOSContracts2.DataIntegrations.Request.Authorize.ConnectionIntent? = nil,
            connectedAccountId: String? = nil
        ) {
            self.userId = userId
            self.accountDisplayName = accountDisplayName
            self.organizationId = organizationId
            self.connectionOwner = connectionOwner
            self.returnTo = returnTo
            self.codeChallenge = codeChallenge
            self.codeChallengeMethod = codeChallengeMethod
            self.config = config
            self.connectionIntent = connectionIntent
            self.connectedAccountId = connectedAccountId
        }
    }
}

extension WorkOSContracts2.DataIntegrations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Credentials: Hashable, Sendable, JSON.Coded {
        public var userId: String
        public var organizationId: String?
        public var connectedAccountId: String?
        public var connectionOwner: WorkOSContracts2.DataIntegrations.Request.Credentials.ConnectionOwner?
        public var supportsMultipleConnections: Bool?

        public init(
            userId: String,
            organizationId: String? = nil,
            connectedAccountId: String? = nil,
            connectionOwner: WorkOSContracts2.DataIntegrations.Request.Credentials.ConnectionOwner? = nil,
            supportsMultipleConnections: Bool? = nil
        ) {
            self.userId = userId
            self.organizationId = organizationId
            self.connectedAccountId = connectedAccountId
            self.connectionOwner = connectionOwner
            self.supportsMultipleConnections = supportsMultipleConnections
        }
    }
}

extension WorkOSContracts2.DataIntegrations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Token: Hashable, Sendable, JSON.Coded {
        public var userId: String
        public var organizationId: String?
        public var connectedAccountId: String?
        public var connectionOwner: WorkOSContracts2.DataIntegrations.Request.Token.ConnectionOwner?
        public var supportsMultipleConnections: Bool?

        public init(
            userId: String,
            organizationId: String? = nil,
            connectedAccountId: String? = nil,
            connectionOwner: WorkOSContracts2.DataIntegrations.Request.Token.ConnectionOwner? = nil,
            supportsMultipleConnections: Bool? = nil
        ) {
            self.userId = userId
            self.organizationId = organizationId
            self.connectedAccountId = connectedAccountId
            self.connectionOwner = connectionOwner
            self.supportsMultipleConnections = supportsMultipleConnections
        }
    }
}

extension WorkOSContracts2.DataIntegrations.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension WorkOSContracts2.DataIntegrations.Request.ListQuery.Ownership {
    public var description: String { rawValue }
}

extension WorkOSContracts2.DataIntegrations.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case normal
        case desc
        case asc
    }
}

extension WorkOSContracts2.DataIntegrations.Request.ListQuery {
    public enum Ownership: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case user
        case organization
    }
}

extension WorkOSContracts2.DataIntegrations.Request.Create.Ownership {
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

extension WorkOSContracts2.DataIntegrations.Request.Create.AuthMethods {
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

extension WorkOSContracts2.DataIntegrations.Request.Create {
    public enum Ownership: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case organization
        case other(String)
    }
}

extension WorkOSContracts2.DataIntegrations.Request.Create {
    public enum AuthMethods: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oauth
        case apiKey
        case clientCredentials
        case other(String)
    }
}

extension WorkOSContracts2.DataIntegrations.Request.Authorize.ConnectionOwner {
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

extension WorkOSContracts2.DataIntegrations.Request.Authorize.ConnectionIntent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "add": .add
            case "reauthorize": .reauthorize
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .add: "add"
        case .reauthorize: "reauthorize"
        case .other(let value): value
        }
    }
}

extension WorkOSContracts2.DataIntegrations.Request.Authorize {
    public enum ConnectionOwner: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case organization
        case other(String)
    }
}

extension WorkOSContracts2.DataIntegrations.Request.Authorize {
    public enum ConnectionIntent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case add
        case reauthorize
        case other(String)
    }
}

extension WorkOSContracts2.DataIntegrations.Request.Credentials.ConnectionOwner {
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

extension WorkOSContracts2.DataIntegrations.Request.Credentials {
    public enum ConnectionOwner: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case organization
        case other(String)
    }
}

extension WorkOSContracts2.DataIntegrations.Request.Token.ConnectionOwner {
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

extension WorkOSContracts2.DataIntegrations.Request.Token {
    public enum ConnectionOwner: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case organization
        case other(String)
    }
}
