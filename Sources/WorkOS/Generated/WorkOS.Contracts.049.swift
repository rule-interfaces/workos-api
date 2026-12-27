public import WorkOS_Contracts_1
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Authorization.OrganizationMembership.Resource {
    public struct Permissions: Sendable {
        package let contract: WorkOSContracts.API
        package let organizationMembershipId: String
        package let resourceId: String
    }
}

extension WorkOS.Path.Authorization.OrganizationMembership.Resource {
    public var permissions: WorkOS.Path.Authorization.OrganizationMembership.Resource.Permissions {
        .init(contract: contract, organizationMembershipId: organizationMembershipId, resourceId: resourceId)
    }
}

extension WorkOS.Path.Authorization.OrganizationMembership.Resource.Permissions {
    public func list(
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts1.Authorization.OrganizationMemberships.Resources.Permissions.Request.ListOrganizationMembershipIdResourceIdQuery.Order? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.AuthorizationPermissionList {
        try await self.contract.authorization.organizationMemberships.resources.permissions.list(
            organizationMembershipId: self.organizationMembershipId,
            resourceId: self.resourceId,
            WorkOSContracts1.Authorization.OrganizationMemberships.Resources.Permissions.Request.ListOrganizationMembershipIdResourceIdQuery(before: before, after: after, limit: limit, order: order)
        )
    }
}
