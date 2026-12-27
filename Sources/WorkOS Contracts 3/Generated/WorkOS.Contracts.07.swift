public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts3.UserManagement.Invitations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ByToken: ByToken.Interface, Sendable {
        public protocol Interface {
            func get(token: String) async throws(WorkOS.Failure) -> WorkOS.UserInvite
        }
    }
}

extension WorkOSContracts3.UserManagement.Invitations.ByToken: HTTP.Interface {}

extension WorkOSContracts3.UserManagement.Invitations.ByToken.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "user_management/invitations/by_token"
        \.token
    }
}
