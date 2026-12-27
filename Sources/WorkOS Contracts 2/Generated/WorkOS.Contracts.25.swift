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

extension WorkOSContracts2.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AuthorizedApplications: AuthorizedApplications.Interface, Sendable {
        public protocol Interface {
            func list(id: String, _ query: WorkOSContracts2.Organizations.AuthorizedApplications.Request.ListQuery) async throws(WorkOS.Failure) -> WorkOS.OrganizationAuthorizedConnectApplicationList
        }
    }
}

extension WorkOSContracts2.Organizations.AuthorizedApplications: HTTP.Interface {}

extension WorkOSContracts2.Organizations.AuthorizedApplications.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("organizations/external_id/{}")
        "organizations"
        \.id
        "authorized_applications"
        HTTP.Query.form(WorkOSContracts2.Organizations.AuthorizedApplications.Request.ListQuery.self)
    }
}

extension WorkOSContracts2.Organizations.AuthorizedApplications {
    public enum Request {}
}

extension WorkOSContracts2.Organizations.AuthorizedApplications.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var before: String?
        public var after: String?
        public var limit: Int64?
        public var order: WorkOSContracts2.Organizations.AuthorizedApplications.Request.ListQuery.Order?

        public init(before: String? = nil, after: String? = nil, limit: Int64? = nil, order: WorkOSContracts2.Organizations.AuthorizedApplications.Request.ListQuery.Order? = nil) {
            self.before = before
            self.after = after
            self.limit = limit
            self.order = order
        }
    }
}

extension WorkOSContracts2.Organizations.AuthorizedApplications.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension WorkOSContracts2.Organizations.AuthorizedApplications.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case normal
        case desc
        case asc
    }
}
