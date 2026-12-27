public import WorkOS_Contracts_2
public import WorkOS_Types

extension WorkOS.Path.ProtectedResource {
    public struct Indicators: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.ProtectedResource {
    public var indicators: WorkOS.Path.ProtectedResource.Indicators { .init(contract: contract, id: id) }
}

extension WorkOS.Path.ProtectedResource.Indicators {
    public func list(
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts2.ProtectedResources.Indicators.Request.ListQuery.Order? = nil
    ) async throws(WorkOS.Failure) -> WorkOSContracts2.ProtectedResources.Indicators.Reply.List {
        try await self.contract.protectedResources.indicators.list(
            id: self.id,
            WorkOSContracts2.ProtectedResources.Indicators.Request.ListQuery(before: before, after: after, limit: limit, order: order)
        )
    }
}
