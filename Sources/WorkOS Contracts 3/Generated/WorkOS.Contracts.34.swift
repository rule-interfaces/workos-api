public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts3.UserManagement.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AuthorizedApplications: AuthorizedApplications.Interface, Sendable {
        public protocol Interface {
            func list(id: String, _ query: WorkOSContracts3.UserManagement.Users.AuthorizedApplications.Request.ListQuery) async throws(WorkOS.Failure) -> WorkOS.AuthorizedConnectApplicationList
            func delete(id: String, applicationId: String) async throws(WorkOS.Failure)
        }
    }
}

extension WorkOSContracts3.UserManagement.Users.AuthorizedApplications: HTTP.Interface {}

extension WorkOSContracts3.UserManagement.Users.AuthorizedApplications.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("user_management/users/external_id/{}")
        "user_management/users"
        \.id
        "authorized_applications"
        HTTP.Query.form(WorkOSContracts3.UserManagement.Users.AuthorizedApplications.Request.ListQuery.self)
    }
}

extension WorkOSContracts3.UserManagement.Users.AuthorizedApplications.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "user_management/users"
        \.id
        "authorized_applications"
        \.applicationId
    }
}

extension WorkOSContracts3.UserManagement.Users.AuthorizedApplications {
    public enum Request {}
}

extension WorkOSContracts3.UserManagement.Users.AuthorizedApplications.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var before: String?
        public var after: String?
        public var limit: Int64?
        public var order: WorkOSContracts3.UserManagement.Users.AuthorizedApplications.Request.ListQuery.Order?
        public var organizationId: String?

        public init(
            before: String? = nil,
            after: String? = nil,
            limit: Int64? = nil,
            order: WorkOSContracts3.UserManagement.Users.AuthorizedApplications.Request.ListQuery.Order? = nil,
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

extension WorkOSContracts3.UserManagement.Users.AuthorizedApplications.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension WorkOSContracts3.UserManagement.Users.AuthorizedApplications.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case normal
        case desc
        case asc
    }
}
