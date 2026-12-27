public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts3.UserManagement.OrganizationMemberships {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            func list(id: String, _ query: WorkOSContracts3.UserManagement.OrganizationMemberships.Groups.Request.ListQuery) async throws(WorkOS.Failure) -> WorkOS.GroupList
        }
    }
}

extension WorkOSContracts3.UserManagement.OrganizationMemberships.Groups: HTTP.Interface {}

extension WorkOSContracts3.UserManagement.OrganizationMemberships.Groups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "user_management/organization_memberships"
        \.id
        "groups"
        HTTP.Query.form(WorkOSContracts3.UserManagement.OrganizationMemberships.Groups.Request.ListQuery.self)
    }
}

extension WorkOSContracts3.UserManagement.OrganizationMemberships.Groups {
    public enum Request {}
}

extension WorkOSContracts3.UserManagement.OrganizationMemberships.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var before: String?
        public var after: String?
        public var limit: Int64?
        public var order: WorkOSContracts3.UserManagement.OrganizationMemberships.Groups.Request.ListQuery.Order?

        public init(before: String? = nil, after: String? = nil, limit: Int64? = nil, order: WorkOSContracts3.UserManagement.OrganizationMemberships.Groups.Request.ListQuery.Order? = nil) {
            self.before = before
            self.after = after
            self.limit = limit
            self.order = order
        }
    }
}

extension WorkOSContracts3.UserManagement.OrganizationMemberships.Groups.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension WorkOSContracts3.UserManagement.OrganizationMemberships.Groups.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case normal
        case desc
        case asc
    }
}
