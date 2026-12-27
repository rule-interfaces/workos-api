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
    public struct DataKey: DataKey.Interface, Sendable {
        public protocol Interface {
            func create(_ request: WorkOSContracts3.Vault.V1.Keys.DataKey.Request.Create) async throws(WorkOS.Failure) -> WorkOS.CreateDataKeyResponse
        }
    }
}

extension WorkOSContracts3.Vault.V1.Keys.DataKey: HTTP.Interface {}

extension WorkOSContracts3.Vault.V1.Keys.DataKey.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "vault/v1/keys/data-key"
        HTTP.Body.json(WorkOSContracts3.Vault.V1.Keys.DataKey.Request.Create.self)
    }
}

extension WorkOSContracts3.Vault.V1.Keys.DataKey {
    public enum Request {}
}

extension WorkOSContracts3.Vault.V1.Keys.DataKey.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var context: [String: String]

        public init(context: [String: String]) {
            self.context = context
        }
    }
}
