public import WorkOS_Contracts_2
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
        ownership: WorkOSContracts2.Organizations.DataIntegrationConfigurations.Request.ReplaceQuery.Ownership? = nil,
        enabled: Bool? = nil,
        scopes: [String]? = nil,
        clientId: String? = nil,
        clientSecret: String? = nil,
        config: [String: String]? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.DataIntegrationConfigurationResponse {
        try await self.contract.organizations.dataIntegrationConfigurations.replace(
            id: self.id,
            slug: self.slug,
            WorkOSContracts2.Organizations.DataIntegrationConfigurations.Request.ReplaceQuery(ownership: ownership),
            WorkOSContracts2.Organizations.DataIntegrationConfigurations.Request.Replace(enabled: enabled, scopes: scopes, clientId: clientId, clientSecret: clientSecret, config: config)
        )
    }
}
