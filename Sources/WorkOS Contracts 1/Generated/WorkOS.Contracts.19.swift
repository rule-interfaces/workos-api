public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts1.Auth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Challenges: Challenges.Interface, Sendable {
        public protocol Interface {
            func verify(id: String, _ request: WorkOSContracts1.Auth.Challenges.Request.Verify) async throws(WorkOS.Failure) -> WorkOS.AuthenticationChallengeVerifyResponse
        }
    }
}

extension WorkOSContracts1.Auth.Challenges: HTTP.Interface {}

extension WorkOSContracts1.Auth.Challenges.Verify: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "auth/challenges"
        \.id
        "verify"
        HTTP.Body.json(WorkOSContracts1.Auth.Challenges.Request.Verify.self)
    }
}

extension WorkOSContracts1.Auth.Challenges {
    public enum Request {}
}

extension WorkOSContracts1.Auth.Challenges.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Verify: Hashable, Sendable, JSON.Coded {
        public var code: String

        public init(code: String) {
            self.code = code
        }
    }
}
