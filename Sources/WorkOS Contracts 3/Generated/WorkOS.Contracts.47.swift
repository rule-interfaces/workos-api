public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts3.Vault.V1.Keys {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metadata: Metadata.Interface, Sendable {
        public protocol Interface {
            func replace(_ request: WorkOSContracts3.Vault.V1.Keys.Metadata.Request.Replace) async throws(WorkOS.Failure) -> [String: WorkOS.VaultKey]
        }
    }
}

extension WorkOSContracts3.Vault.V1.Keys.Metadata: HTTP.Interface {}

extension WorkOSContracts3.Vault.V1.Keys.Metadata.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "vault/v1/keys/metadata"
        HTTP.Body.json(WorkOSContracts3.Vault.V1.Keys.Metadata.Request.Replace.self)
    }
}

extension WorkOSContracts3.Vault.V1.Keys.Metadata {
    public enum Request {}
}

extension WorkOSContracts3.Vault.V1.Keys.Metadata.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var keyContext: [String: String]

        public init(keyContext: [String: String]) {
            self.keyContext = keyContext
        }
    }
}
