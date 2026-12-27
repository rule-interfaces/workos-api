public import WorkOS_Contracts_1
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Authorization.OrganizationMembership {
    public struct Resources: Sendable {
        package let contract: WorkOSContracts.API
        package let organizationMembershipId: String
    }
}

extension WorkOS.Path.Authorization.OrganizationMembership {
    public var resources: WorkOS.Path.Authorization.OrganizationMembership.Resources { .init(contract: contract, organizationMembershipId: organizationMembershipId) }
}

extension WorkOS.Path.Authorization.OrganizationMembership.Resources {
    public func list(
        permissionSlug: String,
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts1.Authorization.OrganizationMemberships.Resources.Request.ListQuery.Order? = nil,
        parentResourceId: String? = nil,
        parentResourceTypeSlug: String? = nil,
        parentResourceExternalId: String? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.AuthorizationResourceList {
        try await self.contract.authorization.organizationMemberships.resources.list(
            organizationMembershipId: self.organizationMembershipId,
            WorkOSContracts1.Authorization.OrganizationMemberships.Resources.Request.ListQuery(
                permissionSlug: permissionSlug,
                before: before,
                after: after,
                limit: limit,
                order: order,
                parentResourceId: parentResourceId,
                parentResourceTypeSlug: parentResourceTypeSlug,
                parentResourceExternalId: parentResourceExternalId
            )
        )
    }
}
