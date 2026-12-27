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

extension WorkOSContracts1.Authorization.Organizations.Resources {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OrganizationMemberships: OrganizationMemberships.Interface, Sendable {
        public protocol Interface {
            func list(
                id: String,
                resourceTypeSlug: String,
                externalId: String,
                _ query: WorkOSContracts1.Authorization.Organizations.Resources.OrganizationMemberships.Request.ListQuery
            ) async throws(WorkOS.Failure) -> WorkOS.UserOrganizationMembershipBaseWithUserList
        }
    }
}

extension WorkOSContracts1.Authorization.Organizations.Resources.OrganizationMemberships: HTTP.Interface {}

extension WorkOSContracts1.Authorization.Organizations.Resources.OrganizationMemberships.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "authorization/organizations"
        \.id
        "resources"
        \.resourceTypeSlug
        \.externalId
        "organization_memberships"
        HTTP.Query.form(WorkOSContracts1.Authorization.Organizations.Resources.OrganizationMemberships.Request.ListQuery.self)
    }
}

extension WorkOSContracts1.Authorization.Organizations.Resources.OrganizationMemberships {
    public enum Request {}
}

extension WorkOSContracts1.Authorization.Organizations.Resources.OrganizationMemberships.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var permissionSlug: String
        public var before: String?
        public var after: String?
        public var limit: Int64?
        public var order: WorkOSContracts1.Authorization.Organizations.Resources.OrganizationMemberships.Request.ListQuery.Order?
        public var assignment: WorkOSContracts1.Authorization.Organizations.Resources.OrganizationMemberships.Request.ListQuery.Assignment?

        public init(
            permissionSlug: String,
            before: String? = nil,
            after: String? = nil,
            limit: Int64? = nil,
            order: WorkOSContracts1.Authorization.Organizations.Resources.OrganizationMemberships.Request.ListQuery.Order? = nil,
            assignment: WorkOSContracts1.Authorization.Organizations.Resources.OrganizationMemberships.Request.ListQuery.Assignment? = nil
        ) {
            self.permissionSlug = permissionSlug
            self.before = before
            self.after = after
            self.limit = limit
            self.order = order
            self.assignment = assignment
        }
    }
}

extension WorkOSContracts1.Authorization.Organizations.Resources.OrganizationMemberships.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension WorkOSContracts1.Authorization.Organizations.Resources.OrganizationMemberships.Request.ListQuery.Assignment {
    public var description: String { rawValue }
}

extension WorkOSContracts1.Authorization.Organizations.Resources.OrganizationMemberships.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case normal
        case desc
        case asc
    }
}

extension WorkOSContracts1.Authorization.Organizations.Resources.OrganizationMemberships.Request.ListQuery {
    public enum Assignment: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case direct
        case indirect
    }
}
