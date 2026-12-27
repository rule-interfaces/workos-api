public import WorkOS_Contracts_1
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Agents.Claims {
    public struct Attempts: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.Agents.Claims {
    public var attempts: WorkOS.Path.Agents.Claims.Attempts { .init(contract: contract) }
}

extension WorkOS.Path.Agents.Claims.Attempts {
    public func update(
        claimAttemptToken: String,
        user: WorkOSContracts1.Agents.Claims.Attempts.Request.Update.User,
        organizationId: String? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.ClaimViewResponse {
        try await self.contract.agents.claims.attempts.update(WorkOSContracts1.Agents.Claims.Attempts.Request.Update(claimAttemptToken: claimAttemptToken, user: user, organizationId: organizationId))
    }
}
