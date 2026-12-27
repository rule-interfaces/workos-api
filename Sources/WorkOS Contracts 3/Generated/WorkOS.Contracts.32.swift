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
public import WorkOS_Types_1

extension WorkOSContracts3.UserManagement.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApiKeys: ApiKeys.Interface, Sendable {
        public protocol Interface {
            func list(id: String, _ query: WorkOSContracts3.UserManagement.Users.ApiKeys.Request.ListQuery) async throws(WorkOS.Failure) -> WorkOS.UserApiKeyList
            func create(id: String, _ request: WorkOSContracts3.UserManagement.Users.ApiKeys.Request.Create) async throws(WorkOS.Failure) -> WorkOS.UserApiKeyWithValue
        }
    }
}

extension WorkOSContracts3.UserManagement.Users.ApiKeys: HTTP.Interface {}

extension WorkOSContracts3.UserManagement.Users.ApiKeys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("user_management/users/external_id/{}")
        "user_management/users"
        \.id
        "api_keys"
        HTTP.Query.form(WorkOSContracts3.UserManagement.Users.ApiKeys.Request.ListQuery.self)
    }
}

extension WorkOSContracts3.UserManagement.Users.ApiKeys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "user_management/users"
        \.id
        "api_keys"
        HTTP.Body.json(WorkOSContracts3.UserManagement.Users.ApiKeys.Request.Create.self)
    }
}

extension WorkOSContracts3.UserManagement.Users.ApiKeys {
    public enum Request {}
}

extension WorkOSContracts3.UserManagement.Users.ApiKeys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var before: String?
        public var after: String?
        public var limit: Int64?
        public var order: WorkOSContracts3.UserManagement.Users.ApiKeys.Request.ListQuery.Order?
        public var organizationId: String?

        public init(
            before: String? = nil,
            after: String? = nil,
            limit: Int64? = nil,
            order: WorkOSContracts3.UserManagement.Users.ApiKeys.Request.ListQuery.Order? = nil,
            organizationId: String? = nil
        ) {
            self.before = before
            self.after = after
            self.limit = limit
            self.order = order
            self.organizationId = organizationId
        }
    }
}

extension WorkOSContracts3.UserManagement.Users.ApiKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var organizationId: String
        public var permissions: [String]?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(name: String, organizationId: String, permissions: [String]? = nil, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.name = name
            self.organizationId = organizationId
            self.permissions = permissions
            self.expiresAt = expiresAt
        }
    }
}

extension WorkOSContracts3.UserManagement.Users.ApiKeys.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension WorkOSContracts3.UserManagement.Users.ApiKeys.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case normal
        case desc
        case asc
    }
}
