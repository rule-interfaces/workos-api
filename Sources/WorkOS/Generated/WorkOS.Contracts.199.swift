public import Coder
public import IETF_RFC_3986
public import WorkOS_Contracts_2
public import WorkOS_Types_1

extension WorkOS.Path {
    public struct DataIntegration: Sendable {
        package let contract: WorkOSContracts.API
        package let slug: String
    }
}

extension WorkOS.Path {
    public func dataIntegration(_ slug: String) -> WorkOS.Path.DataIntegration { .init(contract: contract, slug: slug) }
}

extension WorkOS.Path.DataIntegration {
    public func get(organizationId: String? = nil) async throws(WorkOS.Failure) -> WorkOS.DataIntegration {
        try await self.contract.dataIntegrations.get(slug: self.slug, WorkOSContracts2.DataIntegrations.Request.GetQuery(organizationId: organizationId))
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
        try await self.contract.dataIntegrations.update(
            slug: self.slug,
            WorkOSContracts2.DataIntegrations.Request.UpdateQuery(organizationId: organizationId),
            WorkOSContracts2.DataIntegrations.Request.Update(description: description, enabled: enabled, scopes: scopes, credentials: credentials, apiKey: apiKey, customProvider: customProvider)
        )
    }

    public func delete(organizationId: String? = nil) async throws(WorkOS.Failure) {
        try await self.contract.dataIntegrations.delete(slug: self.slug, WorkOSContracts2.DataIntegrations.Request.DeleteQuery(organizationId: organizationId))
    }

    public func authorize(
        userId: String,
        accountDisplayName: String? = nil,
        organizationId: String? = nil,
        connectionOwner: WorkOSContracts2.DataIntegrations.Request.Authorize.ConnectionOwner? = nil,
        returnTo: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        codeChallenge: String? = nil,
        codeChallengeMethod: String? = nil,
        config: [String: String]? = nil,
        connectionIntent: WorkOSContracts2.DataIntegrations.Request.Authorize.ConnectionIntent? = nil,
        connectedAccountId: String? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.DataIntegrationAuthorizeUrlResponse {
        try await self.contract.dataIntegrations.authorize(
            slug: self.slug,
            WorkOSContracts2.DataIntegrations.Request.Authorize(
                userId: userId,
                accountDisplayName: accountDisplayName,
                organizationId: organizationId,
                connectionOwner: connectionOwner,
                returnTo: returnTo,
                codeChallenge: codeChallenge,
                codeChallengeMethod: codeChallengeMethod,
                config: config,
                connectionIntent: connectionIntent,
                connectedAccountId: connectedAccountId
            )
        )
    }

    public func credentials(
        userId: String,
        organizationId: String? = nil,
        connectedAccountId: String? = nil,
        connectionOwner: WorkOSContracts2.DataIntegrations.Request.Credentials.ConnectionOwner? = nil,
        supportsMultipleConnections: Bool? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.DataIntegrationCredentialsResponse {
        try await self.contract.dataIntegrations.credentials(
            slug: self.slug,
            WorkOSContracts2.DataIntegrations.Request.Credentials(
                userId: userId,
                organizationId: organizationId,
                connectedAccountId: connectedAccountId,
                connectionOwner: connectionOwner,
                supportsMultipleConnections: supportsMultipleConnections
            )
        )
    }

    public func token(
        userId: String,
        organizationId: String? = nil,
        connectedAccountId: String? = nil,
        connectionOwner: WorkOSContracts2.DataIntegrations.Request.Token.ConnectionOwner? = nil,
        supportsMultipleConnections: Bool? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.DataIntegrationAccessTokenResponse {
        try await self.contract.dataIntegrations.token(
            slug: self.slug,
            WorkOSContracts2.DataIntegrations.Request.Token(
                userId: userId,
                organizationId: organizationId,
                connectedAccountId: connectedAccountId,
                connectionOwner: connectionOwner,
                supportsMultipleConnections: supportsMultipleConnections
            )
        )
    }
}
