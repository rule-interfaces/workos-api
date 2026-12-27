public import WorkOS_Contracts_2
public import WorkOS_Types

extension WorkOS.Path.FeatureFlag {
    public struct Enable: Sendable {
        package let contract: WorkOSContracts.API
        package let slug: String
    }
}

extension WorkOS.Path.FeatureFlag {
    public var enable: WorkOS.Path.FeatureFlag.Enable { .init(contract: contract, slug: slug) }
}

extension WorkOS.Path.FeatureFlag.Enable {
    public func replace() async throws(WorkOS.Failure) -> WorkOSContracts2.FeatureFlags.Enable.Reply.Replace { try await self.contract.featureFlags.enable.replace(slug: self.slug) }
}
