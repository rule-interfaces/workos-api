import WorkOS_Contracts_2
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Platform {
    public struct Team: Sendable {
        package let contract: WorkOSContracts.API
        package let teamId: String
    }
}

extension WorkOS.Path.Platform {
    public func team(_ teamId: String) -> WorkOS.Path.Platform.Team { .init(contract: contract, teamId: teamId) }
}

extension WorkOS.Path.Platform.Team {
    public func get() async throws(WorkOS.Failure) -> WorkOS.Team { try await self.contract.platform.teams.get(teamId: self.teamId) }
}
