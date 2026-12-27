public import HTTP
public import HTTP_Router_Interface
public import Interface

extension WorkOSContracts3.UserManagement.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EmailVerification: EmailVerification.Interface, Sendable {
        public protocol Interface {
            var confirm: WorkOSContracts3.UserManagement.Users.EmailVerification.Confirm { get }
            var send: WorkOSContracts3.UserManagement.Users.EmailVerification.Send { get }
        }
    }
}

extension WorkOSContracts3.UserManagement.Users.EmailVerification: HTTP.Interface {}
