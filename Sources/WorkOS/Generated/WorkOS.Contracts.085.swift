public import WorkOS_Contracts_2
public import WorkOS_Types

extension WorkOS.Path {
    public struct OrganizationDomains: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path {
    public var organizationDomains: WorkOS.Path.OrganizationDomains { .init(contract: contract) }
}

extension WorkOS.Path.OrganizationDomains {
    public func create(domain: String, organizationId: String) async throws(WorkOS.Failure) -> WorkOSContracts2.OrganizationDomains.Reply.Create {
        try await self.contract.organizationDomains.create(WorkOSContracts2.OrganizationDomains.Request.Create(domain: domain, organizationId: organizationId))
    }
}
