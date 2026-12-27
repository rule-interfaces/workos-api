import WorkOS_Contracts_2
public import WorkOS_Types

extension WorkOS.Path.Radar {
    public struct Detection: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.Radar {
    public func detection(_ id: String) -> WorkOS.Path.Radar.Detection { .init(contract: contract, id: id) }
}

extension WorkOS.Path.Radar.Detection {
    public func get() async throws(WorkOS.Failure) -> WorkOS.RadarDetection { try await self.contract.radar.detections.get(id: self.id) }
}
