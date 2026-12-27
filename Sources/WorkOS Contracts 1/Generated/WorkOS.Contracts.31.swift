public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts1.Authorization {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OrganizationMemberships: OrganizationMemberships.Interface, Sendable {
        public protocol Interface {
            var resources: WorkOSContracts1.Authorization.OrganizationMemberships.Resources { get }
            var roleAssignments: WorkOSContracts1.Authorization.OrganizationMemberships.RoleAssignments { get }
            func check(organizationMembershipId: String, _ request: WorkOSContracts1.Authorization.OrganizationMemberships.Request.Check) async throws(WorkOS.Failure) -> WorkOS.AuthorizationCheck
        }
    }
}

extension WorkOSContracts1.Authorization.OrganizationMemberships: HTTP.Interface {}

extension WorkOSContracts1.Authorization.OrganizationMemberships.Check: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "authorization/organization_memberships"
        \.organizationMembershipId
        "check"
        HTTP.Body.json(WorkOSContracts1.Authorization.OrganizationMemberships.Request.Check.self)
    }
}

extension WorkOSContracts1.Authorization.OrganizationMemberships {
    public enum Request {}
}

extension WorkOSContracts1.Authorization.OrganizationMemberships.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Check: Hashable, Sendable, JSON.Coded {
        public var permissionSlug: String
        public var resourceId: String?
        public var resourceExternalId: String?
        public var resourceTypeSlug: String?

        public init(permissionSlug: String, resourceId: String? = nil, resourceExternalId: String? = nil, resourceTypeSlug: String? = nil) {
            self.permissionSlug = permissionSlug
            self.resourceId = resourceId
            self.resourceExternalId = resourceExternalId
            self.resourceTypeSlug = resourceTypeSlug
        }
    }
}
