public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts3.Vault.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Keys: Keys.Interface, Sendable {
        public protocol Interface {
            var dataKey: WorkOSContracts3.Vault.V1.Keys.DataKey { get }
            var decrypt: WorkOSContracts3.Vault.V1.Keys.Decrypt { get }
            var metadata: WorkOSContracts3.Vault.V1.Keys.Metadata { get }
            var rekey: WorkOSContracts3.Vault.V1.Keys.Rekey { get }
            func get(_ query: WorkOSContracts3.Vault.V1.Keys.Request.GetQuery) async throws(WorkOS.Failure) -> WorkOS.VaultKeyListResponse
            func get(id: String) async throws(WorkOS.Failure) -> WorkOS.VaultKey
            func update(id: String, _ request: WorkOSContracts3.Vault.V1.Keys.Request.Update) async throws(WorkOS.Failure) -> WorkOS.UpdateVaultKeyResponse
            func delete(id: String) async throws(WorkOS.Failure) -> WorkOS.DeleteVaultKeyResponse
        }
    }
}

extension WorkOSContracts3.Vault.V1.Keys: HTTP.Interface {}

extension WorkOSContracts3.Vault.V1.Keys.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "vault/v1/keys"
        HTTP.Query.form(WorkOSContracts3.Vault.V1.Keys.Request.GetQuery.self)
    }
}

extension WorkOSContracts3.Vault.V1.Keys.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "vault/v1/keys"
        \.id
    }
}

extension WorkOSContracts3.Vault.V1.Keys.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        HTTP.Segments.Except("vault/v1/keys/metadata")
        "vault/v1/keys"
        \.id
        HTTP.Body.json(WorkOSContracts3.Vault.V1.Keys.Request.Update.self)
    }
}

extension WorkOSContracts3.Vault.V1.Keys.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "vault/v1/keys"
        \.id
    }
}

extension WorkOSContracts3.Vault.V1.Keys {
    public enum Request {}
}

extension WorkOSContracts3.Vault.V1.Keys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var before: String?
        public var after: String?
        public var search: String?

        public init(limit: Int64? = nil, before: String? = nil, after: String? = nil, search: String? = nil) {
            self.limit = limit
            self.before = before
            self.after = after
            self.search = search
        }
    }
}

extension WorkOSContracts3.Vault.V1.Keys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var rotationPeriod: Int64

        public init(rotationPeriod: Int64) {
            self.rotationPeriod = rotationPeriod
        }
    }
}
