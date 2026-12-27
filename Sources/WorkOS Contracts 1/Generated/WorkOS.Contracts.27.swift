public import HTTP
public import HTTP_Router_Interface
public import Interface

extension WorkOSContracts1.Authorization {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            var roleAssignments: WorkOSContracts1.Authorization.Groups.RoleAssignments { get }
        }
    }
}

extension WorkOSContracts1.Authorization.Groups: HTTP.Interface {}
