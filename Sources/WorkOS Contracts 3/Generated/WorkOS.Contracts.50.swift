public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import WorkOS_Types

extension WorkOSContracts3.Vault.V1.Kv {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Name: Name.Interface, Sendable {
        public protocol Interface {
            func get(name: String) async throws(WorkOS.Failure) -> WorkOS.VaultObject
        }
    }
}

extension WorkOSContracts3.Vault.V1.Kv.Name: HTTP.Interface {}

extension WorkOSContracts3.Vault.V1.Kv.Name.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "vault/v1/kv/name"
        \.name
    }
}
