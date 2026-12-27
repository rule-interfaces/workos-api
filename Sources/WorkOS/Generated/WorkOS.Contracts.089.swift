public import WorkOS_Types

extension WorkOS.Path {
    public struct Platform: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path {
    public var platform: WorkOS.Path.Platform { .init(contract: contract) }
}
