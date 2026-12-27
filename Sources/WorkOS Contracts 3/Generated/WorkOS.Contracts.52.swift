public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts3.Vault.V1.Kv {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Versions: Versions.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(WorkOS.Failure) -> WorkOS.VersionListResponse
        }
    }
}

extension WorkOSContracts3.Vault.V1.Kv.Versions: HTTP.Interface {}

extension WorkOSContracts3.Vault.V1.Kv.Versions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("vault/v1/kv/name/{}")
        "vault/v1/kv"
        \.id
        "versions"
    }
}
