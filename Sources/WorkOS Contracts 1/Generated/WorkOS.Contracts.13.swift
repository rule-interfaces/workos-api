public import Coder
public import HTTP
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

extension WorkOSContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApiKeys: ApiKeys.Interface, Sendable {
        public protocol Interface {
            var validations: WorkOSContracts1.ApiKeys.Validations { get }
            func delete(id: String) async throws(WorkOS.Failure)
            func expire(id: String, _ request: WorkOSContracts1.ApiKeys.Request.Expire) async throws(WorkOS.Failure) -> WorkOS.ApiKey
        }
    }
}

extension WorkOSContracts1.ApiKeys: HTTP.Interface {}

extension WorkOSContracts1.ApiKeys.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "api_keys"
        \.id
    }
}

extension WorkOSContracts1.ApiKeys.Expire: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api_keys"
        \.id
        "expire"
        HTTP.Body.json(WorkOSContracts1.ApiKeys.Request.Expire.self)
    }
}

extension WorkOSContracts1.ApiKeys {
    public enum Request {}
}

extension WorkOSContracts1.ApiKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Expire: Hashable, Sendable, JSON.Coded {
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.expiresAt = expiresAt
        }
    }
}
