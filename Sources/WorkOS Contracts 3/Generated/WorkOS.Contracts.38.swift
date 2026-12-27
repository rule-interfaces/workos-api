public import HTTP
public import HTTP_Router_Interface
public import Interface

extension WorkOSContracts3.UserManagement.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct PendingAuths: PendingAuths.Interface, Sendable {
        public protocol Interface {
            var revoke: WorkOSContracts3.UserManagement.Users.PendingAuths.Revoke { get }
        }
    }
}

extension WorkOSContracts3.UserManagement.Users.PendingAuths: HTTP.Interface {}
