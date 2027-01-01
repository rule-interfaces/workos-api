import WorkOS_Contracts_2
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
        organizationId: String? = nil,
        description: String? = nil,
        enabled: Bool? = nil,
        scopes: [String]? = nil,
        credentials: WorkOS.DataIntegrationCredentialsInput? = nil,
        apiKey: WorkOS.ApiKeyInstallation? = nil,
        customProvider: WorkOS.UpdateCustomProviderDefinition? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.DataIntegration {
        try await self.contract.dataIntegrations.organization.update(
            slug: self.slug,
            WorkOSContracts2.DataIntegrations.Organization.Request.UpdateQuery(organizationId: organizationId),
            WorkOSContracts2.DataIntegrations.Organization.Request.Update(
                description: description,
                enabled: enabled,
                scopes: scopes,
                credentials: credentials,
                apiKey: apiKey,
                customProvider: customProvider
            )
        )
    }

    public func delete(organizationId: String? = nil) async throws(WorkOS.Failure) {
        try await self.contract.dataIntegrations.organization.delete(slug: self.slug, WorkOSContracts2.DataIntegrations.Organization.Request.DeleteQuery(organizationId: organizationId))
    }
}
