public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts2.DataIntegrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Finish: Finish.Interface, Sendable {
        public protocol Interface {
            func create(_ request: WorkOSContracts2.DataIntegrations.Finish.Request.Create) async throws(WorkOS.Failure) -> WorkOS.DataIntegrationFinishConnectionResponse
        }
    }
}

extension WorkOSContracts2.DataIntegrations.Finish: HTTP.Interface {}

extension WorkOSContracts2.DataIntegrations.Finish.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "data-integrations/finish"
        HTTP.Body.json(WorkOSContracts2.DataIntegrations.Finish.Request.Create.self)
    }
}

extension WorkOSContracts2.DataIntegrations.Finish {
    public enum Request {}
}

extension WorkOSContracts2.DataIntegrations.Finish.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var connectCode: String
        public var codeVerifier: String
        public var state: String?

        public init(connectCode: String, codeVerifier: String, state: String? = nil) {
            self.connectCode = connectCode
            self.codeVerifier = codeVerifier
            self.state = state
        }
    }
}
