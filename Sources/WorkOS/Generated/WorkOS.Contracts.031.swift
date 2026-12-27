public import HTTP
public import HTTP_Router_Reply
import WorkOS_Contracts_1
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Auth {
    public struct Factor: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.Auth {
    public func factor(_ id: String) -> WorkOS.Path.Auth.Factor { .init(contract: contract, id: id) }
}

extension WorkOS.Path.Auth.Factor {
    public func get() async throws(WorkOS.Failure) -> WorkOS.AuthenticationFactor { try await self.contract.auth.factors.get(id: self.id) }

    public func delete() async throws(WorkOS.Failure) { _ = try await self.contract.auth.factors.delete(id: self.id) }

    public func challenge(smsTemplate: String? = nil) async throws(WorkOS.Failure) -> WorkOS.AuthenticationChallenge {
        try await self.contract.auth.factors.challenge(id: self.id, WorkOSContracts1.Auth.Factors.Request.Challenge(smsTemplate: smsTemplate))
    }

    public func deleteReply() async throws(WorkOS.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> { try await self.contract.auth.factors.delete(id: self.id) }
}
