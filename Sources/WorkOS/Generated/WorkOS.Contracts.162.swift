public import WorkOS_Contracts_3
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.UserManagement.User {
    public struct FeatureFlags: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.UserManagement.User {
    public var featureFlags: WorkOS.Path.UserManagement.User.FeatureFlags { .init(contract: contract, id: id) }
}

extension WorkOS.Path.UserManagement.User.FeatureFlags {
    public func list(
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts3.UserManagement.Users.FeatureFlags.Request.ListQuery.Order? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.FlagList {
        try await self.contract.userManagement.users.featureFlags.list(
            id: self.id,
            WorkOSContracts3.UserManagement.Users.FeatureFlags.Request.ListQuery(before: before, after: after, limit: limit, order: order)
        )
    }
}
