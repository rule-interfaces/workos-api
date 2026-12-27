public import WorkOS_Contracts_1
public import WorkOS_Types

extension WorkOS.Path.Authorization.Resource {
    public struct RoleAssignments: Sendable {
        package let contract: WorkOSContracts.API
        package let resourceId: String
    }
}

extension WorkOS.Path.Authorization.Resource {
    public var roleAssignments: WorkOS.Path.Authorization.Resource.RoleAssignments { .init(contract: contract, resourceId: resourceId) }
}

extension WorkOS.Path.Authorization.Resource.RoleAssignments {
    public func list(
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts1.Authorization.Resources.RoleAssignments.Request.ListQuery.Order? = nil,
        roleSlug: String? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.UserRoleAssignmentList {
        try await self.contract.authorization.resources.roleAssignments.list(
            resourceId: self.resourceId,
            WorkOSContracts1.Authorization.Resources.RoleAssignments.Request.ListQuery(before: before, after: after, limit: limit, order: order, roleSlug: roleSlug)
        )
    }
}
