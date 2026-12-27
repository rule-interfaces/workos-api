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

extension WorkOSContracts1.Authorization.OrganizationMemberships {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resources: Resources.Interface, Sendable {
        public protocol Interface {
            var permissions: WorkOSContracts1.Authorization.OrganizationMemberships.Resources.Permissions { get }
            func list(
                organizationMembershipId: String,
                _ query: WorkOSContracts1.Authorization.OrganizationMemberships.Resources.Request.ListQuery
            ) async throws(WorkOS.Failure) -> WorkOS.AuthorizationResourceList
        }
    }
}

extension WorkOSContracts1.Authorization.OrganizationMemberships.Resources: HTTP.Interface {}

extension WorkOSContracts1.Authorization.OrganizationMemberships.Resources.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "authorization/organization_memberships"
        \.organizationMembershipId
        "resources"
        HTTP.Query.form(WorkOSContracts1.Authorization.OrganizationMemberships.Resources.Request.ListQuery.self)
    }
}

extension WorkOSContracts1.Authorization.OrganizationMemberships.Resources {
    public enum Request {}
}

extension WorkOSContracts1.Authorization.OrganizationMemberships.Resources.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var permissionSlug: String
        public var before: String?
        public var after: String?
        public var limit: Int64?
        public var order: WorkOSContracts1.Authorization.OrganizationMemberships.Resources.Request.ListQuery.Order?
        public var parentResourceId: String?
        public var parentResourceTypeSlug: String?
        public var parentResourceExternalId: String?

        public init(
            permissionSlug: String,
            before: String? = nil,
            after: String? = nil,
            limit: Int64? = nil,
            order: WorkOSContracts1.Authorization.OrganizationMemberships.Resources.Request.ListQuery.Order? = nil,
            parentResourceId: String? = nil,
            parentResourceTypeSlug: String? = nil,
            parentResourceExternalId: String? = nil
        ) {
            self.permissionSlug = permissionSlug
            self.before = before
            self.after = after
            self.limit = limit
            self.order = order
            self.parentResourceId = parentResourceId
            self.parentResourceTypeSlug = parentResourceTypeSlug
            self.parentResourceExternalId = parentResourceExternalId
        }
    }
}

extension WorkOSContracts1.Authorization.OrganizationMemberships.Resources.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension WorkOSContracts1.Authorization.OrganizationMemberships.Resources.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case normal
        case desc
        case asc
    }
}
