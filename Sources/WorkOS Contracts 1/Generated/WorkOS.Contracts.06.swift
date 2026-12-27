public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts1.Agents.Credentials {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Validate: Validate.Interface, Sendable {
        public protocol Interface {
            func create(_ request: WorkOSContracts1.Agents.Credentials.Validate.Request.CreateBody) async throws(WorkOS.Failure) -> WorkOS.AgentCredentialValidation
        }
    }
}

extension WorkOSContracts1.Agents.Credentials.Validate: HTTP.Interface {}

extension WorkOSContracts1.Agents.Credentials.Validate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "agents/credentials/validate"
        HTTP.Body.json(WorkOSContracts1.Agents.Credentials.Validate.Request.CreateBody.self)
    }
}

extension WorkOSContracts1.Agents.Credentials.Validate {
    public enum Request {}
}

extension WorkOSContracts1.Agents.Credentials.Validate.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case apiKey(WorkOSContracts1.Agents.Credentials.Validate.Request.CreateBody.ApiKey)
        indirect case accessToken(WorkOSContracts1.Agents.Credentials.Validate.Request.CreateBody.AccessToken)
        case other(JSON)
    }
}

extension WorkOSContracts1.Agents.Credentials.Validate.Request.CreateBody.ApiKey.TypeValue {
    public var description: String { rawValue }
}

extension WorkOSContracts1.Agents.Credentials.Validate.Request.CreateBody.ApiKey {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apiKey = "api_key"
    }
}

extension WorkOSContracts1.Agents.Credentials.Validate.Request.CreateBody.AccessToken.TypeValue {
    public var description: String { rawValue }
}

extension WorkOSContracts1.Agents.Credentials.Validate.Request.CreateBody.AccessToken {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accessToken = "access_token"
    }
}

extension WorkOSContracts1.Agents.Credentials.Validate.Request.CreateBody {
    public static var coder: WorkOS.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("api_key") { return .apiKey(try WorkOSContracts1.Agents.Credentials.Validate.Request.CreateBody.ApiKey.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("access_token") {
                    return .accessToken(try WorkOSContracts1.Agents.Credentials.Validate.Request.CreateBody.AccessToken.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .apiKey(let value): try WorkOSContracts1.Agents.Credentials.Validate.Request.CreateBody.ApiKey.coder.json(value)
                case .accessToken(let value): try WorkOSContracts1.Agents.Credentials.Validate.Request.CreateBody.AccessToken.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension WorkOSContracts1.Agents.Credentials.Validate.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiKey: Hashable, Sendable, JSON.Coded {
        public let type: WorkOSContracts1.Agents.Credentials.Validate.Request.CreateBody.ApiKey.TypeValue
        public var credential: String

        public init(credential: String) {
            self.credential = credential
            self.type = .apiKey
        }

        private init(type: WorkOSContracts1.Agents.Credentials.Validate.Request.CreateBody.ApiKey.TypeValue, credential: String) {
            self.type = type
            self.credential = credential
        }
    }
}

extension WorkOSContracts1.Agents.Credentials.Validate.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessToken: Hashable, Sendable, JSON.Coded {
        public let type: WorkOSContracts1.Agents.Credentials.Validate.Request.CreateBody.AccessToken.TypeValue
        public var credential: String
        public var audience: String?

        public init(credential: String, audience: String? = nil) {
            self.credential = credential
            self.audience = audience
            self.type = .accessToken
        }

        private init(type: WorkOSContracts1.Agents.Credentials.Validate.Request.CreateBody.AccessToken.TypeValue, credential: String, audience: String?) {
            self.type = type
            self.credential = credential
            self.audience = audience
        }
    }
}
