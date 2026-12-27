public import WorkOS_Contracts_2
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.ProtectedResource {
    public struct Permissions: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.ProtectedResource {
    public var permissions: WorkOS.Path.ProtectedResource.Permissions { .init(contract: contract, id: id) }
}

extension WorkOS.Path.ProtectedResource.Permissions {
    public func list(
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts2.ProtectedResources.Permissions.Request.ListQuery.Order? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.ProtectedResourcePermissionList {
        try await self.contract.protectedResources.permissions.list(
            id: self.id,
            WorkOSContracts2.ProtectedResources.Permissions.Request.ListQuery(before: before, after: after, limit: limit, order: order)
        )
    }

    public func create(permissions: [WorkOSContracts2.ProtectedResources.Permissions.Request.Create.Permissions]) async throws(WorkOS.Failure) {
        try await self.contract.protectedResources.permissions.create(id: self.id, WorkOSContracts2.ProtectedResources.Permissions.Request.Create(permissions: permissions))
    }
}
