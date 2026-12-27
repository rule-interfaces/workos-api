public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts1.Agents.Blueprints.Tokens {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Validate: Validate.Interface, Sendable {
        public protocol Interface {
            func create(agentBlueprintId: String, _ request: WorkOSContracts1.Agents.Blueprints.Tokens.Validate.Request.Create) async throws(WorkOS.Failure) -> WorkOS.AgentTokenValidation
        }
    }
}

extension WorkOSContracts1.Agents.Blueprints.Tokens.Validate: HTTP.Interface {}

extension WorkOSContracts1.Agents.Blueprints.Tokens.Validate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "agents/blueprints"
        \.agentBlueprintId
        "tokens/validate"
        HTTP.Body.json(WorkOSContracts1.Agents.Blueprints.Tokens.Validate.Request.Create.self)
    }
}

extension WorkOSContracts1.Agents.Blueprints.Tokens.Validate {
    public enum Request {}
}

extension WorkOSContracts1.Agents.Blueprints.Tokens.Validate.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var agentAccessToken: String

        public init(agentAccessToken: String) {
            self.agentAccessToken = agentAccessToken
        }
    }
}
