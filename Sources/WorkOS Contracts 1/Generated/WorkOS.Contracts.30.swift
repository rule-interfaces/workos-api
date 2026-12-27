public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts1.Authorization.OrganizationMemberships {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RoleAssignments: RoleAssignments.Interface, Sendable {
        public protocol Interface {
            func list(
                organizationMembershipId: String,
                _ query: WorkOSContracts1.Authorization.OrganizationMemberships.RoleAssignments.Request.ListQuery
            ) async throws(WorkOS.Failure) -> WorkOS.UserRoleAssignmentList
            func create(
                organizationMembershipId: String,
                _ request: WorkOSContracts1.Authorization.OrganizationMemberships.RoleAssignments.Request.Create
            ) async throws(WorkOS.Failure) -> WorkOS.UserRoleAssignment
            func update(organizationMembershipId: String, _ request: WorkOSContracts1.Authorization.OrganizationMemberships.RoleAssignments.Request.Update) async throws(WorkOS.Failure)
            func delete(
                organizationMembershipId: String,
                _ request: WorkOSContracts1.Authorization.OrganizationMemberships.RoleAssignments.Request.DeleteOrganizationMembershipIdRequest
            ) async throws(WorkOS.Failure)
            func delete(organizationMembershipId: String, roleAssignmentId: String) async throws(WorkOS.Failure)
        }
    }
}

extension WorkOSContracts1.Authorization.OrganizationMemberships.RoleAssignments: HTTP.Interface {}

extension WorkOSContracts1.Authorization.OrganizationMemberships.RoleAssignments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "authorization/organization_memberships"
        \.organizationMembershipId
        "role_assignments"
        HTTP.Query.form(WorkOSContracts1.Authorization.OrganizationMemberships.RoleAssignments.Request.ListQuery.self)
    }
}

extension WorkOSContracts1.Authorization.OrganizationMemberships.RoleAssignments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "authorization/organization_memberships"
        \.organizationMembershipId
        "role_assignments"
        HTTP.Body.json(WorkOSContracts1.Authorization.OrganizationMemberships.RoleAssignments.Request.Create.self)
    }
}

extension WorkOSContracts1.Authorization.OrganizationMemberships.RoleAssignments.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "authorization/organization_memberships"
        \.organizationMembershipId
        "role_assignments"
        HTTP.Body.json(WorkOSContracts1.Authorization.OrganizationMemberships.RoleAssignments.Request.Update.self)
    }
}

extension WorkOSContracts1.Authorization.OrganizationMemberships.RoleAssignments.DeleteOrganizationMembershipIdRequest: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "authorization/organization_memberships"
        \.organizationMembershipId
        "role_assignments"
        HTTP.Body.json(WorkOSContracts1.Authorization.OrganizationMemberships.RoleAssignments.Request.DeleteOrganizationMembershipIdRequest.self)
    }
}

extension WorkOSContracts1.Authorization.OrganizationMemberships.RoleAssignments.DeleteOrganizationMembershipIdRoleAssignmentId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "authorization/organization_memberships"
        \.organizationMembershipId
        "role_assignments"
        \.roleAssignmentId
    }
}

extension WorkOSContracts1.Authorization.OrganizationMemberships.RoleAssignments {
    public enum Request {}
}

extension WorkOSContracts1.Authorization.OrganizationMemberships.RoleAssignments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var before: String?
        public var after: String?
        public var limit: Int64?
        public var order: WorkOSContracts1.Authorization.OrganizationMemberships.RoleAssignments.Request.ListQuery.Order?
        public var resourceId: String?
        public var resourceExternalId: String?
        public var resourceTypeSlug: String?

        public init(
            before: String? = nil,
            after: String? = nil,
            limit: Int64? = nil,
            order: WorkOSContracts1.Authorization.OrganizationMemberships.RoleAssignments.Request.ListQuery.Order? = nil,
            resourceId: String? = nil,
            resourceExternalId: String? = nil,
            resourceTypeSlug: String? = nil
        ) {
            self.before = before
            self.after = after
            self.limit = limit
            self.order = order
            self.resourceId = resourceId
            self.resourceExternalId = resourceExternalId
            self.resourceTypeSlug = resourceTypeSlug
        }
    }
}

extension WorkOSContracts1.Authorization.OrganizationMemberships.RoleAssignments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var roleSlug: String
        public var resourceId: String?
        public var resourceExternalId: String?
        public var resourceTypeSlug: String?

        public init(roleSlug: String, resourceId: String? = nil, resourceExternalId: String? = nil, resourceTypeSlug: String? = nil) {
            self.roleSlug = roleSlug
            self.resourceId = resourceId
            self.resourceExternalId = resourceExternalId
            self.resourceTypeSlug = resourceTypeSlug
        }
    }
}

extension WorkOSContracts1.Authorization.OrganizationMemberships.RoleAssignments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var add: [WorkOS.PatchRoleAssignmentEntry]?
        public var remove: [WorkOS.PatchRoleAssignmentEntry]?

        public init(add: [WorkOS.PatchRoleAssignmentEntry]? = nil, remove: [WorkOS.PatchRoleAssignmentEntry]? = nil) {
            self.add = add
            self.remove = remove
        }
    }
}

extension WorkOSContracts1.Authorization.OrganizationMemberships.RoleAssignments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteOrganizationMembershipIdRequest: Hashable, Sendable, JSON.Coded {
        public var roleSlug: String
        public var resourceId: String?
        public var resourceExternalId: String?
        public var resourceTypeSlug: String?

        public init(roleSlug: String, resourceId: String? = nil, resourceExternalId: String? = nil, resourceTypeSlug: String? = nil) {
            self.roleSlug = roleSlug
            self.resourceId = resourceId
            self.resourceExternalId = resourceExternalId
            self.resourceTypeSlug = resourceTypeSlug
        }
    }
}

extension WorkOSContracts1.Authorization.OrganizationMemberships.RoleAssignments.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension WorkOSContracts1.Authorization.OrganizationMemberships.RoleAssignments.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case normal
        case desc
        case asc
    }
}
