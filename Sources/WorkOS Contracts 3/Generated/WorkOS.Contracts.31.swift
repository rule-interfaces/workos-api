public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import WorkOS_Types

extension WorkOSContracts3.UserManagement.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            func list(id: String, _ query: WorkOSContracts3.UserManagement.Users.Sessions.Request.ListQuery) async throws(WorkOS.Failure) -> WorkOSContracts3.UserManagement.Users.Sessions.Reply.List
        }
    }
}

extension WorkOSContracts3.UserManagement.Users.Sessions: HTTP.Interface {}

extension WorkOSContracts3.UserManagement.Users.Sessions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("user_management/users/external_id/{}")
        "user_management/users"
        \.id
        "sessions"
        HTTP.Query.form(WorkOSContracts3.UserManagement.Users.Sessions.Request.ListQuery.self)
    }
}

extension WorkOSContracts3.UserManagement.Users.Sessions {
    public enum Request {}
}

extension WorkOSContracts3.UserManagement.Users.Sessions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var before: String?
        public var after: String?
        public var limit: Int64?
        public var order: WorkOSContracts3.UserManagement.Users.Sessions.Request.ListQuery.Order?

        public init(before: String? = nil, after: String? = nil, limit: Int64? = nil, order: WorkOSContracts3.UserManagement.Users.Sessions.Request.ListQuery.Order? = nil) {
            self.before = before
            self.after = after
            self.limit = limit
            self.order = order
        }
    }
}

extension WorkOSContracts3.UserManagement.Users.Sessions {
    public enum Reply {}
}

extension WorkOSContracts3.UserManagement.Users.Sessions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var listMetadata: WorkOSContracts3.UserManagement.Users.Sessions.Reply.List.ListMetadata?
        public var data: [WorkOSContracts3.UserManagement.Users.Sessions.Reply.List.Data]?

        public init(
            object: String? = nil,
            listMetadata: WorkOSContracts3.UserManagement.Users.Sessions.Reply.List.ListMetadata? = nil,
            data: [WorkOSContracts3.UserManagement.Users.Sessions.Reply.List.Data]? = nil
        ) {
            self.object = object
            self.listMetadata = listMetadata
            self.data = data
        }
    }
}

extension WorkOSContracts3.UserManagement.Users.Sessions.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension WorkOSContracts3.UserManagement.Users.Sessions.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case normal
        case desc
        case asc
    }
}

extension WorkOSContracts3.UserManagement.Users.Sessions.Reply.List.Data.Object {
    public var description: String { rawValue }
}

extension WorkOSContracts3.UserManagement.Users.Sessions.Reply.List.Data.AuthMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cross_app_auth": .crossAppAuth
            case "external_auth": .externalAuth
            case "impersonation": .impersonation
            case "magic_code": .magicCode
            case "migrated_session": .migratedSession
            case "oauth": .oauth
            case "passkey": .passkey
            case "password": .password
            case "sso": .sso
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .crossAppAuth: "cross_app_auth"
        case .externalAuth: "external_auth"
        case .impersonation: "impersonation"
        case .magicCode: "magic_code"
        case .migratedSession: "migrated_session"
        case .oauth: "oauth"
        case .passkey: "passkey"
        case .password: "password"
        case .sso: "sso"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension WorkOSContracts3.UserManagement.Users.Sessions.Reply.List.Data.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "expired": .expired
            case "revoked": .revoked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .expired: "expired"
        case .revoked: "revoked"
        case .other(let value): value
        }
    }
}

extension WorkOSContracts3.UserManagement.Users.Sessions.Reply.List.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case session
    }
}

extension WorkOSContracts3.UserManagement.Users.Sessions.Reply.List.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Impersonator: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var reason: String?

        public init(email: String, reason: String? = nil) {
            self.email = email
            self.reason = reason
        }
    }
}

extension WorkOSContracts3.UserManagement.Users.Sessions.Reply.List.Data {
    public enum AuthMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case crossAppAuth
        case externalAuth
        case impersonation
        case magicCode
        case migratedSession
        case oauth
        case passkey
        case password
        case sso
        case unknown
        case other(String)
    }
}

extension WorkOSContracts3.UserManagement.Users.Sessions.Reply.List.Data {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case expired
        case revoked
        case other(String)
    }
}

extension WorkOSContracts3.UserManagement.Users.Sessions.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListMetadata: Hashable, Sendable, JSON.Coded {
        public var before: String?
        public var after: String?

        public init(before: String? = nil, after: String? = nil) {
            self.before = before
            self.after = after
        }
    }
}

extension WorkOSContracts3.UserManagement.Users.Sessions.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOSContracts3.UserManagement.Users.Sessions.Reply.List.Data.Object
        public var id: String
        public var userId: String
        public var authMethod: WorkOSContracts3.UserManagement.Users.Sessions.Reply.List.Data.AuthMethod
        public var status: WorkOSContracts3.UserManagement.Users.Sessions.Reply.List.Data.Status
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var impersonator: WorkOSContracts3.UserManagement.Users.Sessions.Reply.List.Data.Impersonator?
        public var ipAddress: String?
        public var organizationId: String?
        public var userAgent: String?
        public var endedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            userId: String,
            authMethod: WorkOSContracts3.UserManagement.Users.Sessions.Reply.List.Data.AuthMethod,
            status: WorkOSContracts3.UserManagement.Users.Sessions.Reply.List.Data.Status,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            impersonator: WorkOSContracts3.UserManagement.Users.Sessions.Reply.List.Data.Impersonator? = nil,
            ipAddress: String? = nil,
            organizationId: String? = nil,
            userAgent: String? = nil,
            endedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.userId = userId
            self.authMethod = authMethod
            self.status = status
            self.expiresAt = expiresAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.impersonator = impersonator
            self.ipAddress = ipAddress
            self.organizationId = organizationId
            self.userAgent = userAgent
            self.endedAt = endedAt
            self.object = .session
        }

        private init(
            object: WorkOSContracts3.UserManagement.Users.Sessions.Reply.List.Data.Object,
            id: String,
            userId: String,
            authMethod: WorkOSContracts3.UserManagement.Users.Sessions.Reply.List.Data.AuthMethod,
            status: WorkOSContracts3.UserManagement.Users.Sessions.Reply.List.Data.Status,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            impersonator: WorkOSContracts3.UserManagement.Users.Sessions.Reply.List.Data.Impersonator?,
            ipAddress: String?,
            organizationId: String?,
            userAgent: String?,
            endedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.object = object
            self.id = id
            self.userId = userId
            self.authMethod = authMethod
            self.status = status
            self.expiresAt = expiresAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.impersonator = impersonator
            self.ipAddress = ipAddress
            self.organizationId = organizationId
            self.userAgent = userAgent
            self.endedAt = endedAt
        }
    }
}
