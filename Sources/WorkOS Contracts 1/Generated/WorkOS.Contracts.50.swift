public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import WorkOS_Types

extension WorkOSContracts1.Connect {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ClientSecrets: ClientSecrets.Interface, Sendable {
        public protocol Interface {
            func delete(id: String) async throws(WorkOS.Failure)
        }
    }
}

extension WorkOSContracts1.Connect.ClientSecrets: HTTP.Interface {}

extension WorkOSContracts1.Connect.ClientSecrets.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "connect/client_secrets"
        \.id
    }
}
