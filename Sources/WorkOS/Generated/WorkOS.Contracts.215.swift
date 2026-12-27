import WorkOS_Contracts_2
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path {
    public struct OrganizationDomain: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path {
    public func organizationDomain(_ id: String) -> WorkOS.Path.OrganizationDomain { .init(contract: contract, id: id) }
}

extension WorkOS.Path.OrganizationDomain {
    public func get() async throws(WorkOS.Failure) -> WorkOS.OrganizationDomainStandAlone { try await self.contract.organizationDomains.get(id: self.id) }

    public func delete() async throws(WorkOS.Failure) { try await self.contract.organizationDomains.delete(id: self.id) }

    public func verify() async throws(WorkOS.Failure) -> WorkOS.OrganizationDomainStandAlone { try await self.contract.organizationDomains.verify(id: self.id) }
}
