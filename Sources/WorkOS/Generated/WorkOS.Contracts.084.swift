public import WorkOS_Contracts_2
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path {
    public struct FeatureFlags: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path {
    public var featureFlags: WorkOS.Path.FeatureFlags { .init(contract: contract) }
}

extension WorkOS.Path.FeatureFlags {
    public func list(
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts2.FeatureFlags.Request.ListQuery.Order? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.FlagList {
        try await self.contract.featureFlags.list(WorkOSContracts2.FeatureFlags.Request.ListQuery(before: before, after: after, limit: limit, order: order))
    }
}
