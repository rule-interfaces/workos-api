import WorkOS_Contracts_1
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Authorization {
    public struct OrganizationMembership: Sendable {
        package let contract: WorkOSContracts.API
        package let organizationMembershipId: String
    }
}

extension WorkOS.Path.Authorization {
    public func organizationMembership(_ organizationMembershipId: String) -> WorkOS.Path.Authorization.OrganizationMembership {
        .init(contract: contract, organizationMembershipId: organizationMembershipId)
    }
}

extension WorkOS.Path.Authorization.OrganizationMembership {
    public func check(permissionSlug: String, resourceId: String? = nil, resourceExternalId: String? = nil, resourceTypeSlug: String? = nil) async throws(WorkOS.Failure) -> WorkOS.AuthorizationCheck {
        try await self.contract.authorization.organizationMemberships.check(
            organizationMembershipId: self.organizationMembershipId,
            WorkOSContracts1.Authorization.OrganizationMemberships.Request.Check(
                permissionSlug: permissionSlug,
                resourceId: resourceId,
                resourceExternalId: resourceExternalId,
                resourceTypeSlug: resourceTypeSlug
            )
        )
    }
}
