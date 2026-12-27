public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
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

extension WorkOSContracts2.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ConnectedAccounts: ConnectedAccounts.Interface, Sendable {
        public protocol Interface {
            func get(id: String, slug: String, _ query: WorkOSContracts2.Organizations.ConnectedAccounts.Request.GetQuery) async throws(WorkOS.Failure) -> WorkOS.ConnectedAccount
            func update(
                id: String,
                slug: String,
                _ headers: WorkOSContracts2.Organizations.ConnectedAccounts.Request.UpdateIdSlugHeaders2,
                _ request: WorkOSContracts2.Organizations.ConnectedAccounts.Request.UpdateIdSlugHeaders
            ) async throws(WorkOS.Failure) -> WorkOS.ConnectedAccount
            func update(
                id: String,
                slug: String,
                _ query: WorkOSContracts2.Organizations.ConnectedAccounts.Request.UpdateIdSlugQuery2,
                _ request: WorkOSContracts2.Organizations.ConnectedAccounts.Request.UpdateIdSlugQuery
            ) async throws(WorkOS.Failure) -> WorkOS.ConnectedAccount
            func delete(id: String, slug: String, _ query: WorkOSContracts2.Organizations.ConnectedAccounts.Request.DeleteQuery) async throws(WorkOS.Failure)
        }
    }
}

extension WorkOSContracts2.Organizations.ConnectedAccounts: HTTP.Interface {}

extension WorkOSContracts2.Organizations.ConnectedAccounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "organizations"
        \.id
        "connected_accounts"
        \.slug
        HTTP.Query.form(WorkOSContracts2.Organizations.ConnectedAccounts.Request.GetQuery.self)
    }
}

extension WorkOSContracts2.Organizations.ConnectedAccounts.UpdateIdSlugHeaders: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "organizations"
        \.id
        "connected_accounts"
        \.slug
        HTTP.Header.record(WorkOSContracts2.Organizations.ConnectedAccounts.Request.UpdateIdSlugHeaders2.self)
        HTTP.Body.json(WorkOSContracts2.Organizations.ConnectedAccounts.Request.UpdateIdSlugHeaders.self)
    }
}

extension WorkOSContracts2.Organizations.ConnectedAccounts.UpdateIdSlugQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "organizations"
        \.id
        "connected_accounts"
        \.slug
        HTTP.Query.form(WorkOSContracts2.Organizations.ConnectedAccounts.Request.UpdateIdSlugQuery2.self)
        HTTP.Body.json(WorkOSContracts2.Organizations.ConnectedAccounts.Request.UpdateIdSlugQuery.self)
    }
}

extension WorkOSContracts2.Organizations.ConnectedAccounts.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "organizations"
        \.id
        "connected_accounts"
        \.slug
        HTTP.Query.form(WorkOSContracts2.Organizations.ConnectedAccounts.Request.DeleteQuery.self)
    }
}

extension WorkOSContracts2.Organizations.ConnectedAccounts {
    public enum Request {}
}

extension WorkOSContracts2.Organizations.ConnectedAccounts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var supportsMultipleConnections: Bool?
        public var connectedAccountId: String?

        public init(supportsMultipleConnections: Bool? = nil, connectedAccountId: String? = nil) {
            self.supportsMultipleConnections = supportsMultipleConnections
            self.connectedAccountId = connectedAccountId
        }
    }
}

extension WorkOSContracts2.Organizations.ConnectedAccounts.Request {
    public struct UpdateIdSlugHeaders2: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension WorkOSContracts2.Organizations.ConnectedAccounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateIdSlugHeaders: Hashable, Sendable, JSON.Coded {
        public var userId: String
        public var accountDisplayName: String?
        public var accountIdentifier: String?
        public var config: [String: String]?
        public var accessToken: String?
        public var refreshToken: String?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var scopes: [String]?
        public var state: WorkOSContracts2.Organizations.ConnectedAccounts.Request.UpdateIdSlugHeaders.State?
        public var metadata: JSON?
        public var connectionIntent: String?

        public init(
            userId: String,
            accountDisplayName: String? = nil,
            accountIdentifier: String? = nil,
            config: [String: String]? = nil,
            accessToken: String? = nil,
            refreshToken: String? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            scopes: [String]? = nil,
            state: WorkOSContracts2.Organizations.ConnectedAccounts.Request.UpdateIdSlugHeaders.State? = nil,
            metadata: JSON? = nil,
            connectionIntent: String? = nil
        ) {
            self.userId = userId
            self.accountDisplayName = accountDisplayName
            self.accountIdentifier = accountIdentifier
            self.config = config
            self.accessToken = accessToken
            self.refreshToken = refreshToken
            self.expiresAt = expiresAt
            self.scopes = scopes
            self.state = state
            self.metadata = metadata
            self.connectionIntent = connectionIntent
        }
    }
}

extension WorkOSContracts2.Organizations.ConnectedAccounts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateIdSlugQuery2: Hashable, Sendable, Form.Coded {
        public var supportsMultipleConnections: Bool?
        public var connectedAccountId: String?
        public var connectionIntent: String?

        public init(supportsMultipleConnections: Bool? = nil, connectedAccountId: String? = nil, connectionIntent: String? = nil) {
            self.supportsMultipleConnections = supportsMultipleConnections
            self.connectedAccountId = connectedAccountId
            self.connectionIntent = connectionIntent
        }
    }
}

extension WorkOSContracts2.Organizations.ConnectedAccounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateIdSlugQuery: Hashable, Sendable, JSON.Coded {
        public var userId: String
        public var accountDisplayName: String?
        public var accountIdentifier: String?
        public var config: [String: String]?
        public var accessToken: String?
        public var refreshToken: String?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var scopes: [String]?
        public var state: WorkOSContracts2.Organizations.ConnectedAccounts.Request.UpdateIdSlugQuery.State?

        public init(
            userId: String,
            accountDisplayName: String? = nil,
            accountIdentifier: String? = nil,
            config: [String: String]? = nil,
            accessToken: String? = nil,
            refreshToken: String? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            scopes: [String]? = nil,
            state: WorkOSContracts2.Organizations.ConnectedAccounts.Request.UpdateIdSlugQuery.State? = nil
        ) {
            self.userId = userId
            self.accountDisplayName = accountDisplayName
            self.accountIdentifier = accountIdentifier
            self.config = config
            self.accessToken = accessToken
            self.refreshToken = refreshToken
            self.expiresAt = expiresAt
            self.scopes = scopes
            self.state = state
        }
    }
}

extension WorkOSContracts2.Organizations.ConnectedAccounts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var supportsMultipleConnections: Bool?
        public var connectedAccountId: String?

        public init(supportsMultipleConnections: Bool? = nil, connectedAccountId: String? = nil) {
            self.supportsMultipleConnections = supportsMultipleConnections
            self.connectedAccountId = connectedAccountId
        }
    }
}

extension WorkOSContracts2.Organizations.ConnectedAccounts.Request.UpdateIdSlugHeaders2 {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension WorkOSContracts2.Organizations.ConnectedAccounts.Request.UpdateIdSlugHeaders2 {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension WorkOSContracts2.Organizations.ConnectedAccounts.Request.UpdateIdSlugHeaders.State {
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

extension WorkOSContracts2.Organizations.ConnectedAccounts.Request.UpdateIdSlugHeaders {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case connected
        case needsReauthorization
        case other(String)
    }
}

extension WorkOSContracts2.Organizations.ConnectedAccounts.Request.UpdateIdSlugQuery.State {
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

extension WorkOSContracts2.Organizations.ConnectedAccounts.Request.UpdateIdSlugQuery {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case connected
        case needsReauthorization
        case other(String)
    }
}
