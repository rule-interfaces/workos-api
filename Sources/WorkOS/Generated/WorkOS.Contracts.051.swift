public import WorkOS_Contracts_1
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Authorization.OrganizationMembership.ExternalResource {
    public struct Permissions: Sendable {
        package let contract: WorkOSContracts.API
        package let organizationMembershipId: String
        package let resourceTypeSlug: String
        package let externalId: String
    }
}

extension WorkOS.Path.Authorization.OrganizationMembership.ExternalResource {
    public var permissions: WorkOS.Path.Authorization.OrganizationMembership.ExternalResource.Permissions {
        .init(contract: contract, organizationMembershipId: organizationMembershipId, resourceTypeSlug: resourceTypeSlug, externalId: externalId)
    }
}

extension WorkOS.Path.Authorization.OrganizationMembership.ExternalResource.Permissions {
    public func list(
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts1.Authorization.OrganizationMemberships.Resources.Permissions.Request.ListOrganizationMembershipIdResourceTypeSlugQuery.Order? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.AuthorizationPermissionList {
        try await self.contract.authorization.organizationMemberships.resources.permissions.list(
            organizationMembershipId: self.organizationMembershipId,
            resourceTypeSlug: self.resourceTypeSlug,
            externalId: self.externalId,
            WorkOSContracts1.Authorization.OrganizationMemberships.Resources.Permissions.Request.ListOrganizationMembershipIdResourceTypeSlugQuery(
                before: before,
                after: after,
                limit: limit,
                order: order
            )
        )
    }
}
