public import WorkOS_Types

extension WorkOS.Path.Radar {
    public struct Lists: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.Radar {
    public var lists: WorkOS.Path.Radar.Lists { .init(contract: contract) }
}
