public import WorkOS_Contracts_2
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Organization {
    public struct DataIntegrationConfiguration: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
        package let slug: String
    }
}

extension WorkOS.Path.Organization {
    public func dataIntegrationConfiguration(_ slug: String) -> WorkOS.Path.Organization.DataIntegrationConfiguration { .init(contract: contract, id: id, slug: slug) }
}

extension WorkOS.Path.Organization.DataIntegrationConfiguration {
    public func replace(
        _ query: WorkOSContracts2.Organizations.DataIntegrationConfigurations.Request.ReplaceQuery,
        _ request: WorkOSContracts2.Organizations.DataIntegrationConfigurations.Request.Replace
    ) async throws(WorkOS.Failure) -> WorkOS.DataIntegrationConfigurationResponse {
        try await self.contract.organizations.dataIntegrationConfigurations.replace(id: self.id, slug: self.slug, query, request)
    }
}
