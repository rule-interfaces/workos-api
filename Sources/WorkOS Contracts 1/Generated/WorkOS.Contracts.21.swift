public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts1.Auth {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Factors: Factors.Interface, Sendable {
        public protocol Interface {
            var enroll: WorkOSContracts1.Auth.Factors.Enroll { get }
            func get(id: String) async throws(WorkOS.Failure) -> WorkOS.AuthenticationFactor
            func delete(id: String) async throws(WorkOS.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing>
            func challenge(id: String, _ request: WorkOSContracts1.Auth.Factors.Request.Challenge) async throws(WorkOS.Failure) -> WorkOS.AuthenticationChallenge
        }
    }
}

extension WorkOSContracts1.Auth.Factors: HTTP.Interface {}

extension WorkOSContracts1.Auth.Factors.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "auth/factors"
        \.id
    }
}

extension WorkOSContracts1.Auth.Factors.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "auth/factors"
        \.id
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Nothing>, WorkOS.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Nothing()), or: WorkOS.Failure.refusal)
    }
}

extension WorkOSContracts1.Auth.Factors.Challenge: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "auth/factors"
        \.id
        "challenge"
        HTTP.Body.json(WorkOSContracts1.Auth.Factors.Request.Challenge.self)
    }
}

extension WorkOSContracts1.Auth.Factors {
    public enum Request {}
}

extension WorkOSContracts1.Auth.Factors.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Challenge: Hashable, Sendable, JSON.Coded {
        public var smsTemplate: String?

        public init(smsTemplate: String? = nil) {
            self.smsTemplate = smsTemplate
        }
    }
}
