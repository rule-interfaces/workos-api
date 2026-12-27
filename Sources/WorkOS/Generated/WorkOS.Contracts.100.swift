import WorkOS_Contracts_2
public import WorkOS_Types

extension WorkOS.Path.Radar {
    public struct Attempt: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.Radar {
    public func attempt(_ id: String) -> WorkOS.Path.Radar.Attempt { .init(contract: contract, id: id) }
}

extension WorkOS.Path.Radar.Attempt {
    public func update(challengeStatus: String? = nil, attemptStatus: String? = nil) async throws(WorkOS.Failure) {
        try await self.contract.radar.attempts.update(id: self.id, WorkOSContracts2.Radar.Attempts.Request.Update(challengeStatus: challengeStatus, attemptStatus: attemptStatus))
    }
}
