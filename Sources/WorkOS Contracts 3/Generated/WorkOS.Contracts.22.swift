public import HTTP
public import HTTP_Router_Interface
public import Interface

extension WorkOSContracts3.UserManagement {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            var logout: WorkOSContracts3.UserManagement.Sessions.Logout { get }
            var revoke: WorkOSContracts3.UserManagement.Sessions.Revoke { get }
        }
    }
}

extension WorkOSContracts3.UserManagement.Sessions: HTTP.Interface {}
