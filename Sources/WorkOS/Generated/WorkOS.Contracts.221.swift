public import WorkOS_Contracts_2
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Organization {
    public struct FeatureFlags: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.Organization {
    public var featureFlags: WorkOS.Path.Organization.FeatureFlags { .init(contract: contract, id: id) }
}

extension WorkOS.Path.Organization.FeatureFlags {
    public func list(
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts2.Organizations.FeatureFlags.Request.ListQuery.Order? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.FlagList {
        try await self.contract.organizations.featureFlags.list(id: self.id, WorkOSContracts2.Organizations.FeatureFlags.Request.ListQuery(before: before, after: after, limit: limit, order: order))
    }
}
