public import WorkOS_Types

extension WorkOS.Path {
    public struct Radar: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path {
    public var radar: WorkOS.Path.Radar { .init(contract: contract) }
}
