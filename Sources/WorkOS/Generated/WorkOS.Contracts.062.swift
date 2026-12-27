public import WorkOS_Contracts_1
public import WorkOS_Types

extension WorkOS.Path.Authorization.Organization.ExternalResource {
    public struct RoleAssignments: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
        package let resourceTypeSlug: String
        package let externalId: String
    }
}

extension WorkOS.Path.Authorization.Organization.ExternalResource {
    public var roleAssignments: WorkOS.Path.Authorization.Organization.ExternalResource.RoleAssignments {
        .init(contract: contract, id: id, resourceTypeSlug: resourceTypeSlug, externalId: externalId)
    }
}

extension WorkOS.Path.Authorization.Organization.ExternalResource.RoleAssignments {
    public func list(
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts1.Authorization.Organizations.Resources.RoleAssignments.Request.ListQuery.Order? = nil,
        roleSlug: String? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.UserRoleAssignmentList {
        try await self.contract.authorization.organizations.resources.roleAssignments.list(
            id: self.id,
            resourceTypeSlug: self.resourceTypeSlug,
            externalId: self.externalId,
            WorkOSContracts1.Authorization.Organizations.Resources.RoleAssignments.Request.ListQuery(before: before, after: after, limit: limit, order: order, roleSlug: roleSlug)
        )
    }
}
