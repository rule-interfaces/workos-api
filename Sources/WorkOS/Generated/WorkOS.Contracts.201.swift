public import WorkOS_Contracts_2
public import WorkOS_Types_1

extension WorkOS.Path.DataIntegration {
    public struct ClientCredentials: Sendable {
        package let contract: WorkOSContracts.API
        package let slug: String
    }
}

extension WorkOS.Path.DataIntegration {
    public var clientCredentials: WorkOS.Path.DataIntegration.ClientCredentials { .init(contract: contract, slug: slug) }
}

extension WorkOS.Path.DataIntegration.ClientCredentials {
    public func create(
        userId: String,
        clientId: String,
        clientSecret: String,
        accountDisplayName: String? = nil,
        accountIdentifier: String? = nil,
        organizationId: String? = nil,
        connectionOwner: WorkOSContracts2.DataIntegrations.ClientCredentials.Request.Create.ConnectionOwner? = nil,
        config: [String: String]? = nil,
        idempotencyKey: String? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.ConnectedAccount {
        try await self.contract.dataIntegrations.clientCredentials.create(
            slug: self.slug,
            WorkOSContracts2.DataIntegrations.ClientCredentials.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            WorkOSContracts2.DataIntegrations.ClientCredentials.Request.Create(
                userId: userId,
                clientId: clientId,
                clientSecret: clientSecret,
                accountDisplayName: accountDisplayName,
                accountIdentifier: accountIdentifier,
                organizationId: organizationId,
                connectionOwner: connectionOwner,
                config: config
            )
        )
    }

    public func replace(
        userId: String,
        clientId: String,
        clientSecret: String,
        accountDisplayName: String? = nil,
        accountIdentifier: String? = nil,
        organizationId: String? = nil,
        connectionOwner: WorkOSContracts2.DataIntegrations.ClientCredentials.Request.Replace.ConnectionOwner? = nil,
        config: [String: String]? = nil,
        connectionIntent: String? = nil,
        connectedAccountId: String? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.ConnectedAccount {
        try await self.contract.dataIntegrations.clientCredentials.replace(
            slug: self.slug,
            WorkOSContracts2.DataIntegrations.ClientCredentials.Request.Replace(
                userId: userId,
                clientId: clientId,
                clientSecret: clientSecret,
                accountDisplayName: accountDisplayName,
                accountIdentifier: accountIdentifier,
                organizationId: organizationId,
                connectionOwner: connectionOwner,
                config: config,
                connectionIntent: connectionIntent,
                connectedAccountId: connectedAccountId
            )
        )
    }
}
