public import WorkOS_Types

extension WorkOS.Path.Authorization.OrganizationMembership {
    public struct ExternalResource: Sendable {
        package let contract: WorkOSContracts.API
        package let organizationMembershipId: String
        package let resourceTypeSlug: String
        package let externalId: String
    }
}

extension WorkOS.Path.Authorization.OrganizationMembership {
    public func externalResource(_ resourceTypeSlug: String, _ externalId: String) -> WorkOS.Path.Authorization.OrganizationMembership.ExternalResource {
        .init(contract: contract, organizationMembershipId: organizationMembershipId, resourceTypeSlug: resourceTypeSlug, externalId: externalId)
    }
}
