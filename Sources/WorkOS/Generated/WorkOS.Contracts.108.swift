import WorkOS_Contracts_2
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Sso {
    public struct Profile: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.Sso {
    public var profile: WorkOS.Path.Sso.Profile { .init(contract: contract) }
}

extension WorkOS.Path.Sso.Profile {
    public func get() async throws(WorkOS.Failure) -> WorkOS.Profile { try await self.contract.sso.profile.get() }
}
