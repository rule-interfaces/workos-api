public import WorkOS_Contracts_1
public import WorkOS_Types

extension WorkOS.Path.Authorization.Resource {
    public struct OrganizationMemberships: Sendable {
        package let contract: WorkOSContracts.API
        package let resourceId: String
    }
}

extension WorkOS.Path.Authorization.Resource {
    public var organizationMemberships: WorkOS.Path.Authorization.Resource.OrganizationMemberships { .init(contract: contract, resourceId: resourceId) }
}

extension WorkOS.Path.Authorization.Resource.OrganizationMemberships {
    public func list(
        permissionSlug: String,
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts1.Authorization.Resources.OrganizationMemberships.Request.ListQuery.Order? = nil,
        assignment: WorkOSContracts1.Authorization.Resources.OrganizationMemberships.Request.ListQuery.Assignment? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.UserOrganizationMembershipBaseWithUserList {
        try await self.contract.authorization.resources.organizationMemberships.list(
            resourceId: self.resourceId,
            WorkOSContracts1.Authorization.Resources.OrganizationMemberships.Request.ListQuery(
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
