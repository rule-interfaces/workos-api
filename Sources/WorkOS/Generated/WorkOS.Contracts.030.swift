import WorkOS_Contracts_1
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Auth {
    public struct Challenge: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.Auth {
    public func challenge(_ id: String) -> WorkOS.Path.Auth.Challenge { .init(contract: contract, id: id) }
}

extension WorkOS.Path.Auth.Challenge {
    public func verify(code: String) async throws(WorkOS.Failure) -> WorkOS.AuthenticationChallengeVerifyResponse {
        try await self.contract.auth.challenges.verify(id: self.id, WorkOSContracts1.Auth.Challenges.Request.Verify(code: code))
    }
}
