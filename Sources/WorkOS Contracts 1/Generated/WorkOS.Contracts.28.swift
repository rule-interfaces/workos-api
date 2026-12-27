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

extension WorkOSContracts1.Authorization.OrganizationMemberships.Resources {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Permissions: Permissions.Interface, Sendable {
        public protocol Interface {
            func list(
                organizationMembershipId: String,
                resourceId: String,
                _ query: WorkOSContracts1.Authorization.OrganizationMemberships.Resources.Permissions.Request.ListOrganizationMembershipIdResourceIdQuery
            ) async throws(WorkOS.Failure) -> WorkOS.AuthorizationPermissionList
            func list(
                organizationMembershipId: String,
                resourceTypeSlug: String,
                externalId: String,
                _ query: WorkOSContracts1.Authorization.OrganizationMemberships.Resources.Permissions.Request.ListOrganizationMembershipIdResourceTypeSlugQuery
            ) async throws(WorkOS.Failure) -> WorkOS.AuthorizationPermissionList
        }
    }
}

extension WorkOSContracts1.Authorization.OrganizationMemberships.Resources.Permissions: HTTP.Interface {}

extension WorkOSContracts1.Authorization.OrganizationMemberships.Resources.Permissions.ListOrganizationMembershipIdResourceId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "authorization/organization_memberships"
        \.organizationMembershipId
        "resources"
        \.resourceId
        "permissions"
        HTTP.Query.form(WorkOSContracts1.Authorization.OrganizationMemberships.Resources.Permissions.Request.ListOrganizationMembershipIdResourceIdQuery.self)
    }
}

extension WorkOSContracts1.Authorization.OrganizationMemberships.Resources.Permissions.ListOrganizationMembershipIdResourceTypeSlug: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "authorization/organization_memberships"
        \.organizationMembershipId
        "resources"
        \.resourceTypeSlug
        \.externalId
        "permissions"
        HTTP.Query.form(WorkOSContracts1.Authorization.OrganizationMemberships.Resources.Permissions.Request.ListOrganizationMembershipIdResourceTypeSlugQuery.self)
    }
}

extension WorkOSContracts1.Authorization.OrganizationMemberships.Resources.Permissions {
    public enum Request {}
}

extension WorkOSContracts1.Authorization.OrganizationMemberships.Resources.Permissions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListOrganizationMembershipIdResourceIdQuery: Hashable, Sendable, Form.Coded {
        public var before: String?
        public var after: String?
        public var limit: Int64?
        public var order: WorkOSContracts1.Authorization.OrganizationMemberships.Resources.Permissions.Request.ListOrganizationMembershipIdResourceIdQuery.Order?

        public init(
            before: String? = nil,
            after: String? = nil,
            limit: Int64? = nil,
            order: WorkOSContracts1.Authorization.OrganizationMemberships.Resources.Permissions.Request.ListOrganizationMembershipIdResourceIdQuery.Order? = nil
        ) {
            self.before = before
            self.after = after
            self.limit = limit
            self.order = order
        }
    }
}

extension WorkOSContracts1.Authorization.OrganizationMemberships.Resources.Permissions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListOrganizationMembershipIdResourceTypeSlugQuery: Hashable, Sendable, Form.Coded {
        public var before: String?
        public var after: String?
        public var limit: Int64?
        public var order: WorkOSContracts1.Authorization.OrganizationMemberships.Resources.Permissions.Request.ListOrganizationMembershipIdResourceTypeSlugQuery.Order?

        public init(
            before: String? = nil,
            after: String? = nil,
            limit: Int64? = nil,
            order: WorkOSContracts1.Authorization.OrganizationMemberships.Resources.Permissions.Request.ListOrganizationMembershipIdResourceTypeSlugQuery.Order? = nil
        ) {
            self.before = before
            self.after = after
            self.limit = limit
            self.order = order
        }
    }
}

extension WorkOSContracts1.Authorization.OrganizationMemberships.Resources.Permissions.Request.ListOrganizationMembershipIdResourceIdQuery.Order {
    public var description: String { rawValue }
}

extension WorkOSContracts1.Authorization.OrganizationMemberships.Resources.Permissions.Request.ListOrganizationMembershipIdResourceIdQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case normal
        case desc
        case asc
    }
}

extension WorkOSContracts1.Authorization.OrganizationMemberships.Resources.Permissions.Request.ListOrganizationMembershipIdResourceTypeSlugQuery.Order {
    public var description: String { rawValue }
}

extension WorkOSContracts1.Authorization.OrganizationMemberships.Resources.Permissions.Request.ListOrganizationMembershipIdResourceTypeSlugQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case normal
        case desc
        case asc
    }
}
