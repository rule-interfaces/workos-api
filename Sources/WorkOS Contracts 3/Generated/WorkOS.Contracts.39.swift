public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts3.UserManagement.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AuthFactors: AuthFactors.Interface, Sendable {
        public protocol Interface {
            func list(id: String, _ query: WorkOSContracts3.UserManagement.Users.AuthFactors.Request.ListQuery) async throws(WorkOS.Failure) -> WorkOS.UserAuthenticationFactorList
            func create(id: String, _ request: WorkOSContracts3.UserManagement.Users.AuthFactors.Request.Create) async throws(WorkOS.Failure) -> WorkOS.UserAuthenticationFactorEnrollResponse
        }
    }
}

extension WorkOSContracts3.UserManagement.Users.AuthFactors: HTTP.Interface {}

extension WorkOSContracts3.UserManagement.Users.AuthFactors.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("user_management/users/external_id/{}")
        "user_management/users"
        \.id
        "auth_factors"
        HTTP.Query.form(WorkOSContracts3.UserManagement.Users.AuthFactors.Request.ListQuery.self)
    }
}

extension WorkOSContracts3.UserManagement.Users.AuthFactors.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "user_management/users"
        \.id
        "auth_factors"
        HTTP.Body.json(WorkOSContracts3.UserManagement.Users.AuthFactors.Request.Create.self)
    }
}

extension WorkOSContracts3.UserManagement.Users.AuthFactors {
    public enum Request {}
}

extension WorkOSContracts3.UserManagement.Users.AuthFactors.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var before: String?
        public var after: String?
        public var limit: Int64?
        public var order: WorkOSContracts3.UserManagement.Users.AuthFactors.Request.ListQuery.Order?

        public init(before: String? = nil, after: String? = nil, limit: Int64? = nil, order: WorkOSContracts3.UserManagement.Users.AuthFactors.Request.ListQuery.Order? = nil) {
            self.before = before
            self.after = after
            self.limit = limit
            self.order = order
        }
    }
}

extension WorkOSContracts3.UserManagement.Users.AuthFactors.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public let type: WorkOSContracts3.UserManagement.Users.AuthFactors.Request.Create.TypeValue
        public var totpIssuer: String?
        public var totpUser: String?
        public var totpSecret: String?

        public init(totpIssuer: String? = nil, totpUser: String? = nil, totpSecret: String? = nil) {
            self.totpIssuer = totpIssuer
            self.totpUser = totpUser
            self.totpSecret = totpSecret
            self.type = .totp
        }

        private init(type: WorkOSContracts3.UserManagement.Users.AuthFactors.Request.Create.TypeValue, totpIssuer: String?, totpUser: String?, totpSecret: String?) {
            self.type = type
            self.totpIssuer = totpIssuer
            self.totpUser = totpUser
            self.totpSecret = totpSecret
        }
    }
}

extension WorkOSContracts3.UserManagement.Users.AuthFactors.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension WorkOSContracts3.UserManagement.Users.AuthFactors.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case normal
        case desc
        case asc
    }
}

extension WorkOSContracts3.UserManagement.Users.AuthFactors.Request.Create.TypeValue {
    public var description: String { rawValue }
}

extension WorkOSContracts3.UserManagement.Users.AuthFactors.Request.Create {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case totp
    }
}
