import WorkOS_Contracts_2
public import WorkOS_Types

extension WorkOS.Path.ProtectedResource {
    public struct Indicator: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
        package let indicatorId: String
    }
}

extension WorkOS.Path.ProtectedResource {
    public func indicator(_ indicatorId: String) -> WorkOS.Path.ProtectedResource.Indicator { .init(contract: contract, id: id, indicatorId: indicatorId) }
}

extension WorkOS.Path.ProtectedResource.Indicator {
    public func replace() async throws(WorkOS.Failure) { try await self.contract.protectedResources.indicators.replace(id: self.id, indicatorId: self.indicatorId) }

    public func delete() async throws(WorkOS.Failure) { try await self.contract.protectedResources.indicators.delete(id: self.id, indicatorId: self.indicatorId) }
}
