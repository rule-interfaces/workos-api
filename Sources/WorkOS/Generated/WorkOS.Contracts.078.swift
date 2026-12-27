public import WorkOS_Contracts_2
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path {
    public struct DataIntegrations: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path {
    public var dataIntegrations: WorkOS.Path.DataIntegrations { .init(contract: contract) }
}

extension WorkOS.Path.DataIntegrations {
    public func list(
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts2.DataIntegrations.Request.ListQuery.Order? = nil,
        ownership: WorkOSContracts2.DataIntegrations.Request.ListQuery.Ownership? = nil,
        organizationId: String? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.DataIntegrationList {
        try await self.contract.dataIntegrations.list(
            WorkOSContracts2.DataIntegrations.Request.ListQuery(before: before, after: after, limit: limit, order: order, ownership: ownership, organizationId: organizationId)
        )
    }

    public func create(
        provider: String,
        ownership: WorkOSContracts2.DataIntegrations.Request.Create.Ownership? = nil,
        description: String? = nil,
        enabled: Bool? = nil,
        scopes: [String]? = nil,
        authMethods: [WorkOSContracts2.DataIntegrations.Request.Create.AuthMethods]? = nil,
        config: [String: String]? = nil,
        credentials: WorkOS.DataIntegrationCredentialsInput? = nil,
        apiKey: WorkOS.ApiKeyInstallation? = nil,
        customProvider: WorkOS.CustomProviderDefinition? = nil,
        organizationId: String? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.DataIntegration {
        try await self.contract.dataIntegrations.create(
            WorkOSContracts2.DataIntegrations.Request.Create(
                provider: provider,
                ownership: ownership,
                description: description,
                enabled: enabled,
                scopes: scopes,
                authMethods: authMethods,
                config: config,
                credentials: credentials,
                apiKey: apiKey,
                customProvider: customProvider,
                organizationId: organizationId
            )
        )
    }
}
