public import HTTP
public import HTTP_Router_Interface
public import Interface

extension WorkOSContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authorization: Authorization.Interface, Sendable {
        public protocol Interface {
            var groups: WorkOSContracts1.Authorization.Groups { get }
            var organizationMemberships: WorkOSContracts1.Authorization.OrganizationMemberships { get }
            var organizations: WorkOSContracts1.Authorization.Organizations { get }
            var permissions: WorkOSContracts1.Authorization.Permissions { get }
            var resources: WorkOSContracts1.Authorization.Resources { get }
            var roles: WorkOSContracts1.Authorization.Roles { get }
        }
    }
}

extension WorkOSContracts1.Authorization: HTTP.Interface {}
