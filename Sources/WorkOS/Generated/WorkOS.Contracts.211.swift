public import WorkOS_Contracts_2
public import WorkOS_Types

extension WorkOS.Path.FeatureFlag {
    public struct Disable: Sendable {
        package let contract: WorkOSContracts.API
        package let slug: String
    }
}

extension WorkOS.Path.FeatureFlag {
    public var disable: WorkOS.Path.FeatureFlag.Disable { .init(contract: contract, slug: slug) }
}

extension WorkOS.Path.FeatureFlag.Disable {
    public func replace() async throws(WorkOS.Failure) -> WorkOSContracts2.FeatureFlags.Disable.Reply.Replace { try await self.contract.featureFlags.disable.replace(slug: self.slug) }
}
