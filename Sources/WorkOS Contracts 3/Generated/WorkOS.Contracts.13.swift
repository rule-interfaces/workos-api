public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts3.UserManagement.OrganizationMemberships {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Reactivate: Reactivate.Interface, Sendable {
        public protocol Interface {
            func replace(id: String) async throws(WorkOS.Failure) -> WorkOS.UserOrganizationMembership
        }
    }
}

extension WorkOSContracts3.UserManagement.OrganizationMemberships.Reactivate: HTTP.Interface {}

extension WorkOSContracts3.UserManagement.OrganizationMemberships.Reactivate.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "user_management/organization_memberships"
        \.id
        "reactivate"
    }
}
