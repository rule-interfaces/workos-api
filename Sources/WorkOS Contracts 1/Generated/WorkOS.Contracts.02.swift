public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts1.Agents.Blueprints {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Tokens: Tokens.Interface, Sendable {
        public protocol Interface {
            var validate: WorkOSContracts1.Agents.Blueprints.Tokens.Validate { get }
            func callAsFunction(agentBlueprintId: String, _ request: WorkOSContracts1.Agents.Blueprints.Tokens.RequestValues.CallAsFunctionBody) async throws(WorkOS.Failure) -> WorkOS.AgentToken
        }
    }
}

extension WorkOSContracts1.Agents.Blueprints.Tokens: HTTP.Interface {}

extension WorkOSContracts1.Agents.Blueprints.Tokens.Run: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "agents/blueprints"
        \.agentBlueprintId
        "tokens"
        HTTP.Body.json(WorkOSContracts1.Agents.Blueprints.Tokens.RequestValues.CallAsFunctionBody.self)
    }
}

extension WorkOSContracts1.Agents.Blueprints.Tokens {
    public enum RequestValues {}
}

extension WorkOSContracts1.Agents.Blueprints.Tokens.RequestValues {
    public enum CallAsFunctionBody: Hashable, Sendable, JSON.Coded {
        indirect case userDelegated(WorkOSContracts1.Agents.Blueprints.Tokens.RequestValues.CallAsFunctionBody.UserDelegated)
        indirect case autonomous(WorkOSContracts1.Agents.Blueprints.Tokens.RequestValues.CallAsFunctionBody.Autonomous)
        indirect case agentDelegated(WorkOSContracts1.Agents.Blueprints.Tokens.RequestValues.CallAsFunctionBody.AgentDelegated)
        indirect case refresh(WorkOSContracts1.Agents.Blueprints.Tokens.RequestValues.CallAsFunctionBody.Refresh)
        case other(JSON)
    }
}

extension WorkOSContracts1.Agents.Blueprints.Tokens.RequestValues.CallAsFunctionBody.UserDelegated.TypeValue {
    public var description: String { rawValue }
}

extension WorkOSContracts1.Agents.Blueprints.Tokens.RequestValues.CallAsFunctionBody.UserDelegated {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userDelegated = "user_delegated"
    }
}

extension WorkOSContracts1.Agents.Blueprints.Tokens.RequestValues.CallAsFunctionBody.Autonomous.TypeValue {
    public var description: String { rawValue }
}

extension WorkOSContracts1.Agents.Blueprints.Tokens.RequestValues.CallAsFunctionBody.Autonomous {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case autonomous
    }
}

extension WorkOSContracts1.Agents.Blueprints.Tokens.RequestValues.CallAsFunctionBody.AgentDelegated.TypeValue {
    public var description: String { rawValue }
}

extension WorkOSContracts1.Agents.Blueprints.Tokens.RequestValues.CallAsFunctionBody.AgentDelegated {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentDelegated = "agent_delegated"
    }
}

extension WorkOSContracts1.Agents.Blueprints.Tokens.RequestValues.CallAsFunctionBody.Refresh.TypeValue {
    public var description: String { rawValue }
}

extension WorkOSContracts1.Agents.Blueprints.Tokens.RequestValues.CallAsFunctionBody.Refresh {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case refresh
    }
}

extension WorkOSContracts1.Agents.Blueprints.Tokens.RequestValues.CallAsFunctionBody {
    public static var coder: WorkOS.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("user_delegated") {
                    return .userDelegated(try WorkOSContracts1.Agents.Blueprints.Tokens.RequestValues.CallAsFunctionBody.UserDelegated.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("autonomous") {
                    return .autonomous(try WorkOSContracts1.Agents.Blueprints.Tokens.RequestValues.CallAsFunctionBody.Autonomous.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("agent_delegated") {
                    return .agentDelegated(try WorkOSContracts1.Agents.Blueprints.Tokens.RequestValues.CallAsFunctionBody.AgentDelegated.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("refresh") {
                    return .refresh(try WorkOSContracts1.Agents.Blueprints.Tokens.RequestValues.CallAsFunctionBody.Refresh.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .userDelegated(let value): try WorkOSContracts1.Agents.Blueprints.Tokens.RequestValues.CallAsFunctionBody.UserDelegated.coder.json(value)
                case .autonomous(let value): try WorkOSContracts1.Agents.Blueprints.Tokens.RequestValues.CallAsFunctionBody.Autonomous.coder.json(value)
                case .agentDelegated(let value): try WorkOSContracts1.Agents.Blueprints.Tokens.RequestValues.CallAsFunctionBody.AgentDelegated.coder.json(value)
                case .refresh(let value): try WorkOSContracts1.Agents.Blueprints.Tokens.RequestValues.CallAsFunctionBody.Refresh.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension WorkOSContracts1.Agents.Blueprints.Tokens.RequestValues.CallAsFunctionBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserDelegated: Hashable, Sendable, JSON.Coded {
        public let type: WorkOSContracts1.Agents.Blueprints.Tokens.RequestValues.CallAsFunctionBody.UserDelegated.TypeValue
        public var userAccessToken: String
        public var resource: String?
        public var intent: String?

        public init(userAccessToken: String, resource: String? = nil, intent: String? = nil) {
            self.userAccessToken = userAccessToken
            self.resource = resource
            self.intent = intent
            self.type = .userDelegated
        }

        private init(type: WorkOSContracts1.Agents.Blueprints.Tokens.RequestValues.CallAsFunctionBody.UserDelegated.TypeValue, userAccessToken: String, resource: String?, intent: String?) {
            self.type = type
            self.userAccessToken = userAccessToken
            self.resource = resource
            self.intent = intent
        }
    }
}

extension WorkOSContracts1.Agents.Blueprints.Tokens.RequestValues.CallAsFunctionBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Autonomous: Hashable, Sendable, JSON.Coded {
        public let type: WorkOSContracts1.Agents.Blueprints.Tokens.RequestValues.CallAsFunctionBody.Autonomous.TypeValue
        public var organizationId: String
        public var resource: String?
        public var intent: String?

        public init(organizationId: String, resource: String? = nil, intent: String? = nil) {
            self.organizationId = organizationId
            self.resource = resource
            self.intent = intent
            self.type = .autonomous
        }

        private init(type: WorkOSContracts1.Agents.Blueprints.Tokens.RequestValues.CallAsFunctionBody.Autonomous.TypeValue, organizationId: String, resource: String?, intent: String?) {
            self.type = type
            self.organizationId = organizationId
            self.resource = resource
            self.intent = intent
        }
    }
}

extension WorkOSContracts1.Agents.Blueprints.Tokens.RequestValues.CallAsFunctionBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentDelegated: Hashable, Sendable, JSON.Coded {
        public let type: WorkOSContracts1.Agents.Blueprints.Tokens.RequestValues.CallAsFunctionBody.AgentDelegated.TypeValue
        public var agentAccessToken: String
        public var intent: String?

        public init(agentAccessToken: String, intent: String? = nil) {
            self.agentAccessToken = agentAccessToken
            self.intent = intent
            self.type = .agentDelegated
        }

        private init(type: WorkOSContracts1.Agents.Blueprints.Tokens.RequestValues.CallAsFunctionBody.AgentDelegated.TypeValue, agentAccessToken: String, intent: String?) {
            self.type = type
            self.agentAccessToken = agentAccessToken
            self.intent = intent
        }
    }
}

extension WorkOSContracts1.Agents.Blueprints.Tokens.RequestValues.CallAsFunctionBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Refresh: Hashable, Sendable, JSON.Coded {
        public let type: WorkOSContracts1.Agents.Blueprints.Tokens.RequestValues.CallAsFunctionBody.Refresh.TypeValue
        public var refreshToken: String
        public var intent: String?

        public init(refreshToken: String, intent: String? = nil) {
            self.refreshToken = refreshToken
            self.intent = intent
            self.type = .refresh
        }

        private init(type: WorkOSContracts1.Agents.Blueprints.Tokens.RequestValues.CallAsFunctionBody.Refresh.TypeValue, refreshToken: String, intent: String?) {
            self.type = type
            self.refreshToken = refreshToken
            self.intent = intent
        }
    }
}
