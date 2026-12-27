public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts3.UserManagement.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ExternalId: ExternalId.Interface, Sendable {
        public protocol Interface {
            func get(externalId: String) async throws(WorkOS.Failure) -> WorkOS.User
        }
    }
}

extension WorkOSContracts3.UserManagement.Users.ExternalId: HTTP.Interface {}

extension WorkOSContracts3.UserManagement.Users.ExternalId.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "user_management/users/external_id"
        \.externalId
    }
}
