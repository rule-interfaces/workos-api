public import WorkOS_Contracts_1
public import WorkOS_Types

extension WorkOS.Path.Authorization.Organization.ExternalResource {
    public struct OrganizationMemberships: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
        package let resourceTypeSlug: String
        package let externalId: String
    }
}

extension WorkOS.Path.Authorization.Organization.ExternalResource {
    public var organizationMemberships: WorkOS.Path.Authorization.Organization.ExternalResource.OrganizationMemberships {
        .init(contract: contract, id: id, resourceTypeSlug: resourceTypeSlug, externalId: externalId)
    }
}

extension WorkOS.Path.Authorization.Organization.ExternalResource.OrganizationMemberships {
    public func list(
        permissionSlug: String,
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts1.Authorization.Organizations.Resources.OrganizationMemberships.Request.ListQuery.Order? = nil,
        assignment: WorkOSContracts1.Authorization.Organizations.Resources.OrganizationMemberships.Request.ListQuery.Assignment? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.UserOrganizationMembershipBaseWithUserList {
        try await self.contract.authorization.organizations.resources.organizationMemberships.list(
            id: self.id,
            resourceTypeSlug: self.resourceTypeSlug,
            externalId: self.externalId,
            WorkOSContracts1.Authorization.Organizations.Resources.OrganizationMemberships.Request.ListQuery(
                permissionSlug: permissionSlug,
                before: before,
                after: after,
                limit: limit,
                order: order,
                assignment: assignment
            )
        )
    }
}
