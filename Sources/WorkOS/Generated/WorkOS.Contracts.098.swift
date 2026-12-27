public import WorkOS_Types

extension WorkOS.Path.Radar {
    public struct Detections: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.Radar {
    public var detections: WorkOS.Path.Radar.Detections { .init(contract: contract) }
}
