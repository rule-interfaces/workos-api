public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import WorkOS_Types

extension WorkOSContracts3.Vault.V1.Kv {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metadata: Metadata.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(WorkOS.Failure) -> WorkOS.VaultObjectWithoutValue
        }
    }
}

extension WorkOSContracts3.Vault.V1.Kv.Metadata: HTTP.Interface {}

extension WorkOSContracts3.Vault.V1.Kv.Metadata.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("vault/v1/kv/name/{}")
        "vault/v1/kv"
        \.id
        "metadata"
    }
}
