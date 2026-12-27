import WorkOS_Contracts_2
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path {
    public struct FeatureFlag: Sendable {
        package let contract: WorkOSContracts.API
        package let slug: String
    }
}

extension WorkOS.Path {
    public func featureFlag(_ slug: String) -> WorkOS.Path.FeatureFlag { .init(contract: contract, slug: slug) }
}

extension WorkOS.Path.FeatureFlag {
    public func get() async throws(WorkOS.Failure) -> WorkOS.Flag { try await self.contract.featureFlags.get(slug: self.slug) }
}
