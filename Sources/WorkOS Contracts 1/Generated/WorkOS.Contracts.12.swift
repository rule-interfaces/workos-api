public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts1.ApiKeys {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Validations: Validations.Interface, Sendable {
        public protocol Interface {
            func create(_ request: WorkOSContracts1.ApiKeys.Validations.Request.Create) async throws(WorkOS.Failure) -> WorkOS.ApiKeyValidationResponse
        }
    }
}

extension WorkOSContracts1.ApiKeys.Validations: HTTP.Interface {}

extension WorkOSContracts1.ApiKeys.Validations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "api_keys/validations"
        HTTP.Body.json(WorkOSContracts1.ApiKeys.Validations.Request.Create.self)
    }
}

extension WorkOSContracts1.ApiKeys.Validations {
    public enum Request {}
}

extension WorkOSContracts1.ApiKeys.Validations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var value: String

        public init(value: String) {
            self.value = value
        }
    }
}
