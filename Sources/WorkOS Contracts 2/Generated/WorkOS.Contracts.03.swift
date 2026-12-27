import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts2.DataIntegrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ClientCredentials: ClientCredentials.Interface, Sendable {
        public protocol Interface {
            func create(
                slug: String,
                _ headers: WorkOSContracts2.DataIntegrations.ClientCredentials.Request.CreateHeaders,
                _ request: WorkOSContracts2.DataIntegrations.ClientCredentials.Request.Create
            ) async throws(WorkOS.Failure) -> WorkOS.ConnectedAccount
            func replace(slug: String, _ request: WorkOSContracts2.DataIntegrations.ClientCredentials.Request.Replace) async throws(WorkOS.Failure) -> WorkOS.ConnectedAccount
        }
    }
}

extension WorkOSContracts2.DataIntegrations.ClientCredentials: HTTP.Interface {}

extension WorkOSContracts2.DataIntegrations.ClientCredentials.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "data-integrations"
        \.slug
        "client-credentials"
        HTTP.Header.record(WorkOSContracts2.DataIntegrations.ClientCredentials.Request.CreateHeaders.self)
        HTTP.Body.json(WorkOSContracts2.DataIntegrations.ClientCredentials.Request.Create.self)
    }
}

extension WorkOSContracts2.DataIntegrations.ClientCredentials.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "data-integrations"
        \.slug
        "client-credentials"
        HTTP.Body.json(WorkOSContracts2.DataIntegrations.ClientCredentials.Request.Replace.self)
    }
}

extension WorkOSContracts2.DataIntegrations.ClientCredentials {
    public enum Request {}
}

extension WorkOSContracts2.DataIntegrations.ClientCredentials.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension WorkOSContracts2.DataIntegrations.ClientCredentials.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var userId: String
        public var clientId: String
        public var clientSecret: String
        public let connectionIntent: WorkOSContracts2.DataIntegrations.ClientCredentials.Request.Create.ConnectionIntent
        public var accountDisplayName: String?
        public var accountIdentifier: String?
        public var organizationId: String?
        public var connectionOwner: WorkOSContracts2.DataIntegrations.ClientCredentials.Request.Create.ConnectionOwner?
        public var config: [String: String]?

        public init(
            userId: String,
            clientId: String,
            clientSecret: String,
            accountDisplayName: String? = nil,
            accountIdentifier: String? = nil,
            organizationId: String? = nil,
            connectionOwner: WorkOSContracts2.DataIntegrations.ClientCredentials.Request.Create.ConnectionOwner? = nil,
            config: [String: String]? = nil
        ) {
            self.userId = userId
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.accountDisplayName = accountDisplayName
            self.accountIdentifier = accountIdentifier
            self.organizationId = organizationId
            self.connectionOwner = connectionOwner
            self.config = config
            self.connectionIntent = .add
        }

        private init(
            userId: String,
            clientId: String,
            clientSecret: String,
            connectionIntent: WorkOSContracts2.DataIntegrations.ClientCredentials.Request.Create.ConnectionIntent,
            accountDisplayName: String?,
            accountIdentifier: String?,
            organizationId: String?,
            connectionOwner: WorkOSContracts2.DataIntegrations.ClientCredentials.Request.Create.ConnectionOwner?,
            config: [String: String]?
        ) {
            self.userId = userId
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.connectionIntent = connectionIntent
            self.accountDisplayName = accountDisplayName
            self.accountIdentifier = accountIdentifier
            self.organizationId = organizationId
            self.connectionOwner = connectionOwner
            self.config = config
        }
    }
}

extension WorkOSContracts2.DataIntegrations.ClientCredentials.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var userId: String
        public var clientId: String
        public var clientSecret: String
        public var accountDisplayName: String?
        public var accountIdentifier: String?
        public var organizationId: String?
        public var connectionOwner: WorkOSContracts2.DataIntegrations.ClientCredentials.Request.Replace.ConnectionOwner?
        public var config: [String: String]?
        public var connectionIntent: String?
        public var connectedAccountId: String?

        public init(
            userId: String,
            clientId: String,
            clientSecret: String,
            accountDisplayName: String? = nil,
            accountIdentifier: String? = nil,
            organizationId: String? = nil,
            connectionOwner: WorkOSContracts2.DataIntegrations.ClientCredentials.Request.Replace.ConnectionOwner? = nil,
            config: [String: String]? = nil,
            connectionIntent: String? = nil,
            connectedAccountId: String? = nil
        ) {
            self.userId = userId
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.accountDisplayName = accountDisplayName
            self.accountIdentifier = accountIdentifier
            self.organizationId = organizationId
            self.connectionOwner = connectionOwner
            self.config = config
            self.connectionIntent = connectionIntent
            self.connectedAccountId = connectedAccountId
        }
    }
}

extension WorkOSContracts2.DataIntegrations.ClientCredentials.Request.CreateHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension WorkOSContracts2.DataIntegrations.ClientCredentials.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension WorkOSContracts2.DataIntegrations.ClientCredentials.Request.Create.ConnectionOwner {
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

extension WorkOSContracts2.DataIntegrations.ClientCredentials.Request.Create.ConnectionIntent {
    public var description: String { rawValue }
}

extension WorkOSContracts2.DataIntegrations.ClientCredentials.Request.Create {
    public enum ConnectionOwner: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case organization
        case other(String)
    }
}

extension WorkOSContracts2.DataIntegrations.ClientCredentials.Request.Create {
    public enum ConnectionIntent: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case add
    }
}

extension WorkOSContracts2.DataIntegrations.ClientCredentials.Request.Replace.ConnectionOwner {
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

extension WorkOSContracts2.DataIntegrations.ClientCredentials.Request.Replace {
    public enum ConnectionOwner: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case organization
        case other(String)
    }
}
