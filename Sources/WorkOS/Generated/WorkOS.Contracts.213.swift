public import WorkOS_Types

extension WorkOS.Path.FeatureFlag {
    public struct Targets: Sendable {
        package let contract: WorkOSContracts.API
        package let slug: String
    }
}

extension WorkOS.Path.FeatureFlag {
    public var targets: WorkOS.Path.FeatureFlag.Targets { .init(contract: contract, slug: slug) }
}
