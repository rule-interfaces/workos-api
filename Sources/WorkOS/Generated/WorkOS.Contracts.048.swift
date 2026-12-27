public import WorkOS_Types

extension WorkOS.Path.Authorization.OrganizationMembership {
    public struct Resource: Sendable {
        package let contract: WorkOSContracts.API
        package let organizationMembershipId: String
        package let resourceId: String
    }
}

extension WorkOS.Path.Authorization.OrganizationMembership {
    public func resource(_ resourceId: String) -> WorkOS.Path.Authorization.OrganizationMembership.Resource {
        .init(contract: contract, organizationMembershipId: organizationMembershipId, resourceId: resourceId)
    }
}
