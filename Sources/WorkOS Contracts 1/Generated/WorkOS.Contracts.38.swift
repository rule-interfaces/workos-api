public import HTTP
public import HTTP_Router_Interface
public import Interface

extension WorkOSContracts1.Authorization {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Organizations: Organizations.Interface, Sendable {
        public protocol Interface {
            var defaultRole: WorkOSContracts1.Authorization.Organizations.DefaultRole { get }
            var roles: WorkOSContracts1.Authorization.Organizations.Roles { get }
            var resources: WorkOSContracts1.Authorization.Organizations.Resources { get }
        }
    }
}

extension WorkOSContracts1.Authorization.Organizations: HTTP.Interface {}
