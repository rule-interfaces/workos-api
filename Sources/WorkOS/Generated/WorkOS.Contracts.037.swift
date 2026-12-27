public import WorkOS_Types

extension WorkOS.Path.Authorization {
    public struct OrganizationMemberships: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.Authorization {
    public var organizationMemberships: WorkOS.Path.Authorization.OrganizationMemberships { .init(contract: contract) }
}
