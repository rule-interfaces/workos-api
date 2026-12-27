import WorkOS_Contracts_2
public import WorkOS_Types

extension WorkOS.Path.FeatureFlag {
    public struct Target: Sendable {
        package let contract: WorkOSContracts.API
        package let slug: String
        package let resourceId: String
    }
}

extension WorkOS.Path.FeatureFlag {
    public func target(_ resourceId: String) -> WorkOS.Path.FeatureFlag.Target { .init(contract: contract, slug: slug, resourceId: resourceId) }
}

extension WorkOS.Path.FeatureFlag.Target {
    public func update() async throws(WorkOS.Failure) { try await self.contract.featureFlags.targets.update(slug: self.slug, resourceId: self.resourceId) }

    public func delete() async throws(WorkOS.Failure) { try await self.contract.featureFlags.targets.delete(slug: self.slug, resourceId: self.resourceId) }
}
