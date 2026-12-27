import WorkOS_Contracts_3
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.UserManagement {
    public struct RadarChallenge: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.UserManagement {
    public func radarChallenge(_ id: String) -> WorkOS.Path.UserManagement.RadarChallenge { .init(contract: contract, id: id) }
}

extension WorkOS.Path.UserManagement.RadarChallenge {
    public func get() async throws(WorkOS.Failure) -> WorkOS.RadarChallenge { try await self.contract.userManagement.radarChallenges.get(id: self.id) }
}
