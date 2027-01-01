public import WorkOS_Contracts_2
public import WorkOS_Types_1

extension WorkOS.Path.DataIntegration {
    public struct ApiKey: Sendable {
        package let contract: WorkOSContracts.API
        package let slug: String
    }
}

extension WorkOS.Path.DataIntegration {
    public var apiKey: WorkOS.Path.DataIntegration.ApiKey { .init(contract: contract, slug: slug) }
}

extension WorkOS.Path.DataIntegration.ApiKey {
    public func create(
        userId: String,
        secret: String,
        accountDisplayName: String? = nil,
        accountIdentifier: String? = nil,
        organizationId: String? = nil,
        connectionOwner: WorkOSContracts2.DataIntegrations.ApiKey.Request.Create.ConnectionOwner? = nil,
        idempotencyKey: String? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.ConnectedAccount {
        try await self.contract.dataIntegrations.apiKey.create(
            slug: self.slug,
            WorkOSContracts2.DataIntegrations.ApiKey.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            WorkOSContracts2.DataIntegrations.ApiKey.Request.Create(
                userId: userId,
                secret: secret,
                accountDisplayName: accountDisplayName,
                accountIdentifier: accountIdentifier,
                organizationId: organizationId,
                connectionOwner: connectionOwner
            )
        )
    }

    public func replace(
        userId: String,
        secret: String,
        accountDisplayName: String? = nil,
        accountIdentifier: String? = nil,
        organizationId: String? = nil,
        connectionOwner: WorkOSContracts2.DataIntegrations.ApiKey.Request.Replace.ConnectionOwner? = nil,
        connectionIntent: String? = nil,
        connectedAccountId: String? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.ConnectedAccount {
        try await self.contract.dataIntegrations.apiKey.replace(
            slug: self.slug,
            WorkOSContracts2.DataIntegrations.ApiKey.Request.Replace(
                userId: userId,
                secret: secret,
                accountDisplayName: accountDisplayName,
                accountIdentifier: accountIdentifier,
                organizationId: organizationId,
                connectionOwner: connectionOwner,
                connectionIntent: connectionIntent,
                connectedAccountId: connectedAccountId
            )
        )
    }
}
