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

extension WorkOSContracts3.UserManagement.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ConnectedAccounts: ConnectedAccounts.Interface, Sendable {
        public protocol Interface {
            func get(id: String, slug: String, _ query: WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request.GetQuery) async throws(WorkOS.Failure) -> WorkOS.ConnectedAccount
            func update(
                id: String,
                slug: String,
                _ query: WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request.UpdateIdSlugQueryHeadersQuery,
                _ headers: WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request.UpdateIdSlugQueryHeaders2,
                _ request: WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request.UpdateIdSlugQueryHeaders
            ) async throws(WorkOS.Failure) -> WorkOS.ConnectedAccount
            func update(
                id: String,
                slug: String,
                _ query: WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request.UpdateIdSlugQueryRequestQuery,
                _ request: WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request.UpdateIdSlugQueryRequest
            ) async throws(WorkOS.Failure) -> WorkOS.ConnectedAccount
            func delete(id: String, slug: String, _ query: WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request.DeleteQuery) async throws(WorkOS.Failure)
        }
    }
}

extension WorkOSContracts3.UserManagement.Users.ConnectedAccounts: HTTP.Interface {}

extension WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("user_management/users/identities/{}/{}")
        "user_management/users"
        \.id
        "connected_accounts"
        \.slug
        HTTP.Query.form(WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request.GetQuery.self)
    }
}

extension WorkOSContracts3.UserManagement.Users.ConnectedAccounts.UpdateIdSlugQueryHeaders: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "user_management/users"
        \.id
        "connected_accounts"
        \.slug
        HTTP.Query.form(WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request.UpdateIdSlugQueryHeadersQuery.self)
        HTTP.Header.record(WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request.UpdateIdSlugQueryHeaders2.self)
        HTTP.Body.json(WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request.UpdateIdSlugQueryHeaders.self)
    }
}

extension WorkOSContracts3.UserManagement.Users.ConnectedAccounts.UpdateIdSlugQueryRequest: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "user_management/users"
        \.id
        "connected_accounts"
        \.slug
        HTTP.Query.form(WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request.UpdateIdSlugQueryRequestQuery.self)
        HTTP.Body.json(WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request.UpdateIdSlugQueryRequest.self)
    }
}

extension WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "user_management/users"
        \.id
        "connected_accounts"
        \.slug
        HTTP.Query.form(WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request.DeleteQuery.self)
    }
}

extension WorkOSContracts3.UserManagement.Users.ConnectedAccounts {
    public enum Request {}
}

extension WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var organizationId: String?
        public var supportsMultipleConnections: Bool?
        public var connectedAccountId: String?

        public init(organizationId: String? = nil, supportsMultipleConnections: Bool? = nil, connectedAccountId: String? = nil) {
            self.organizationId = organizationId
            self.supportsMultipleConnections = supportsMultipleConnections
            self.connectedAccountId = connectedAccountId
        }
    }
}

extension WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateIdSlugQueryHeadersQuery: Hashable, Sendable, Form.Coded {
        public var organizationId: String?

        public init(organizationId: String? = nil) {
            self.organizationId = organizationId
        }
    }
}

extension WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request {
    public struct UpdateIdSlugQueryHeaders2: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateIdSlugQueryHeaders: Hashable, Sendable, JSON.Coded {
        public var accountDisplayName: String?
        public var accountIdentifier: String?
        public var config: [String: String]?
        public var accessToken: String?
        public var refreshToken: String?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var scopes: [String]?
        public var state: WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request.UpdateIdSlugQueryHeaders.State?
        public var metadata: JSON?
        public var connectionIntent: String?

        public init(
            accountDisplayName: String? = nil,
            accountIdentifier: String? = nil,
            config: [String: String]? = nil,
            accessToken: String? = nil,
            refreshToken: String? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            scopes: [String]? = nil,
            state: WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request.UpdateIdSlugQueryHeaders.State? = nil,
            metadata: JSON? = nil,
            connectionIntent: String? = nil
        ) {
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

extension WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateIdSlugQueryRequestQuery: Hashable, Sendable, Form.Coded {
        public var organizationId: String?
        public var supportsMultipleConnections: Bool?
        public var connectedAccountId: String?
        public var connectionIntent: String?

        public init(organizationId: String? = nil, supportsMultipleConnections: Bool? = nil, connectedAccountId: String? = nil, connectionIntent: String? = nil) {
            self.organizationId = organizationId
            self.supportsMultipleConnections = supportsMultipleConnections
            self.connectedAccountId = connectedAccountId
            self.connectionIntent = connectionIntent
        }
    }
}

extension WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateIdSlugQueryRequest: Hashable, Sendable, JSON.Coded {
        public var accountDisplayName: String?
        public var accountIdentifier: String?
        public var config: [String: String]?
        public var accessToken: String?
        public var refreshToken: String?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var scopes: [String]?
        public var state: WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request.UpdateIdSlugQueryRequest.State?

        public init(
            accountDisplayName: String? = nil,
            accountIdentifier: String? = nil,
            config: [String: String]? = nil,
            accessToken: String? = nil,
            refreshToken: String? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            scopes: [String]? = nil,
            state: WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request.UpdateIdSlugQueryRequest.State? = nil
        ) {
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

extension WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var organizationId: String?
        public var supportsMultipleConnections: Bool?
        public var connectedAccountId: String?

        public init(organizationId: String? = nil, supportsMultipleConnections: Bool? = nil, connectedAccountId: String? = nil) {
            self.organizationId = organizationId
            self.supportsMultipleConnections = supportsMultipleConnections
            self.connectedAccountId = connectedAccountId
        }
    }
}

extension WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request.UpdateIdSlugQueryHeaders2 {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request.UpdateIdSlugQueryHeaders2 {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request.UpdateIdSlugQueryHeaders.State {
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

extension WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request.UpdateIdSlugQueryHeaders {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case connected
        case needsReauthorization
        case other(String)
    }
}

extension WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request.UpdateIdSlugQueryRequest.State {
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

extension WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request.UpdateIdSlugQueryRequest {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case connected
        case needsReauthorization
        case other(String)
    }
}
