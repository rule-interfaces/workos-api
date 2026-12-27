public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts1.Client {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Token: Token.Interface, Sendable {
        public protocol Interface {
            func create(_ request: WorkOSContracts1.Client.Token.Request.Create) async throws(WorkOS.Failure) -> WorkOS.ClientApiTokenResponse
        }
    }
}

extension WorkOSContracts1.Client.Token: HTTP.Interface {}

extension WorkOSContracts1.Client.Token.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "client/token"
        HTTP.Body.json(WorkOSContracts1.Client.Token.Request.Create.self)
    }
}

extension WorkOSContracts1.Client.Token {
    public enum Request {}
}

extension WorkOSContracts1.Client.Token.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var organizationId: String
        public var userId: String

        public init(organizationId: String, userId: String) {
            self.organizationId = organizationId
            self.userId = userId
        }
    }
}
