public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts3.Vault.V1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Kv: Kv.Interface, Sendable {
        public protocol Interface {
            var name: WorkOSContracts3.Vault.V1.Kv.Name { get }
            var metadata: WorkOSContracts3.Vault.V1.Kv.Metadata { get }
            var versions: WorkOSContracts3.Vault.V1.Kv.Versions { get }
            func get(_ query: WorkOSContracts3.Vault.V1.Kv.Request.GetQuery) async throws(WorkOS.Failure) -> WorkOS.VaultObjectList
            func create(_ request: WorkOSContracts3.Vault.V1.Kv.Request.Create) async throws(WorkOS.Failure) -> WorkOS.VaultObjectMetadata
            func get(id: String) async throws(WorkOS.Failure) -> WorkOS.VaultObject
            func update(id: String, _ request: WorkOSContracts3.Vault.V1.Kv.Request.Update) async throws(WorkOS.Failure) -> WorkOS.VaultObjectWithoutValue
            func delete(id: String, _ query: WorkOSContracts3.Vault.V1.Kv.Request.DeleteQuery) async throws(WorkOS.Failure) -> WorkOS.DeleteVaultObjectResponse
        }
    }
}

extension WorkOSContracts3.Vault.V1.Kv: HTTP.Interface {}

extension WorkOSContracts3.Vault.V1.Kv.GetQuery: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "vault/v1/kv"
        HTTP.Query.form(WorkOSContracts3.Vault.V1.Kv.Request.GetQuery.self)
    }
}

extension WorkOSContracts3.Vault.V1.Kv.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "vault/v1/kv"
        HTTP.Body.json(WorkOSContracts3.Vault.V1.Kv.Request.Create.self)
    }
}

extension WorkOSContracts3.Vault.V1.Kv.GetId: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "vault/v1/kv"
        \.id
    }
}

extension WorkOSContracts3.Vault.V1.Kv.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "vault/v1/kv"
        \.id
        HTTP.Body.json(WorkOSContracts3.Vault.V1.Kv.Request.Update.self)
    }
}

extension WorkOSContracts3.Vault.V1.Kv.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "vault/v1/kv"
        \.id
        HTTP.Query.form(WorkOSContracts3.Vault.V1.Kv.Request.DeleteQuery.self)
    }
}

extension WorkOSContracts3.Vault.V1.Kv {
    public enum Request {}
}

extension WorkOSContracts3.Vault.V1.Kv.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var limit: Int64?
        public var before: String?
        public var after: String?
        public var order: WorkOSContracts3.Vault.V1.Kv.Request.GetQuery.Order?
        public var search: String?
        @Named("updatedAfter")
        public var updatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            limit: Int64? = nil,
            before: String? = nil,
            after: String? = nil,
            order: WorkOSContracts3.Vault.V1.Kv.Request.GetQuery.Order? = nil,
            search: String? = nil,
            updatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.limit = limit
            self.before = before
            self.after = after
            self.order = order
            self.search = search
            self.updatedAfter = updatedAfter
        }
    }
}

extension WorkOSContracts3.Vault.V1.Kv.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var keyContext: [String: String]
        public var name: String
        public var value: String

        public init(keyContext: [String: String], name: String, value: String) {
            self.keyContext = keyContext
            self.name = name
            self.value = value
        }
    }
}

extension WorkOSContracts3.Vault.V1.Kv.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var value: String
        public var versionCheck: String?

        public init(value: String, versionCheck: String? = nil) {
            self.value = value
            self.versionCheck = versionCheck
        }
    }
}

extension WorkOSContracts3.Vault.V1.Kv.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var versionCheck: String?

        public init(versionCheck: String? = nil) {
            self.versionCheck = versionCheck
        }
    }
}

extension WorkOSContracts3.Vault.V1.Kv.Request.GetQuery.Order {
    public var description: String { rawValue }
}

extension WorkOSContracts3.Vault.V1.Kv.Request.GetQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case asc
        case desc
    }
}
