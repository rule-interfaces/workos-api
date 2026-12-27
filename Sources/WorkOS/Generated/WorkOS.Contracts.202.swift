public import WorkOS_Contracts_2
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.DataIntegration {
    public struct Organization: Sendable {
        package let contract: WorkOSContracts.API
        package let slug: String
    }
}

extension WorkOS.Path.DataIntegration {
    public var organization: WorkOS.Path.DataIntegration.Organization { .init(contract: contract, slug: slug) }
}

extension WorkOS.Path.DataIntegration.Organization {
    public func get(organizationId: String? = nil) async throws(WorkOS.Failure) -> WorkOS.DataIntegration {
        try await self.contract.dataIntegrations.organization.get(slug: self.slug, WorkOSContracts2.DataIntegrations.Organization.Request.GetQuery(organizationId: organizationId))
    }

    public func update(
        _ query: WorkOSContracts2.DataIntegrations.Organization.Request.UpdateQuery,
        _ request: WorkOSContracts2.DataIntegrations.Organization.Request.Update
    ) async throws(WorkOS.Failure) -> WorkOS.DataIntegration {
        try await self.contract.dataIntegrations.organization.update(slug: self.slug, query, request)
    }

    public func delete(organizationId: String? = nil) async throws(WorkOS.Failure) {
        try await self.contract.dataIntegrations.organization.delete(slug: self.slug, WorkOSContracts2.DataIntegrations.Organization.Request.DeleteQuery(organizationId: organizationId))
    }
}
