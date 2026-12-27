public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts3.UserManagement {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct EmailVerification: EmailVerification.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(WorkOS.Failure) -> WorkOS.EmailVerification
        }
    }
}

extension WorkOSContracts3.UserManagement.EmailVerification: HTTP.Interface {}

extension WorkOSContracts3.UserManagement.EmailVerification.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "user_management/email_verification"
        \.id
    }
}
