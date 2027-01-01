public import Coder
public import IETF_RFC_3339
public import JSON
public import WorkOS_Contracts_2
public import WorkOS_Types_1

extension WorkOS.Path.Organization {
    public struct ConnectedAccount: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
        package let slug: String
    }
}

extension WorkOS.Path.Organization {
    public func connectedAccount(_ slug: String) -> WorkOS.Path.Organization.ConnectedAccount { .init(contract: contract, id: id, slug: slug) }
}

extension WorkOS.Path.Organization.ConnectedAccount {
    public func get(supportsMultipleConnections: Bool? = nil, connectedAccountId: String? = nil) async throws(WorkOS.Failure) -> WorkOS.ConnectedAccount {
        try await self.contract.organizations.connectedAccounts.get(
            id: self.id,
            slug: self.slug,
            WorkOSContracts2.Organizations.ConnectedAccounts.Request.GetQuery(supportsMultipleConnections: supportsMultipleConnections, connectedAccountId: connectedAccountId)
        )
    }

    public func update(
        userId: String,
        accountDisplayName: String? = nil,
        accountIdentifier: String? = nil,
        config: [String: String]? = nil,
        accessToken: String? = nil,
        refreshToken: String? = nil,
        expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        scopes: [String]? = nil,
        state: WorkOSContracts2.Organizations.ConnectedAccounts.Request.UpdateIdSlugHeaders.State? = nil,
        metadata: JSON? = nil,
        connectionIntent: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.ConnectedAccount {
        try await self.contract.organizations.connectedAccounts.update(
            id: self.id,
            slug: self.slug,
            WorkOSContracts2.Organizations.ConnectedAccounts.Request.UpdateIdSlugHeaders2(idempotencyKey: idempotencyKey),
            WorkOSContracts2.Organizations.ConnectedAccounts.Request.UpdateIdSlugHeaders(
                userId: userId,
                accountDisplayName: accountDisplayName,
                accountIdentifier: accountIdentifier,
                config: config,
                accessToken: accessToken,
                refreshToken: refreshToken,
                expiresAt: expiresAt,
                scopes: scopes,
                state: state,
                metadata: metadata,
                connectionIntent: connectionIntent
            )
        )
    }

    public func update(
        userId: String,
        supportsMultipleConnections: Bool? = nil,
        connectedAccountId: String? = nil,
        connectionIntent: String? = nil,
        accountDisplayName: String? = nil,
        accountIdentifier: String? = nil,
        config: [String: String]? = nil,
        accessToken: String? = nil,
        refreshToken: String? = nil,
        expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        scopes: [String]? = nil,
        state: WorkOSContracts2.Organizations.ConnectedAccounts.Request.UpdateIdSlugQuery.State? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.ConnectedAccount {
        try await self.contract.organizations.connectedAccounts.update(
            id: self.id,
            slug: self.slug,
            WorkOSContracts2.Organizations.ConnectedAccounts.Request.UpdateIdSlugQuery2(
                supportsMultipleConnections: supportsMultipleConnections,
                connectedAccountId: connectedAccountId,
                connectionIntent: connectionIntent
            ),
            WorkOSContracts2.Organizations.ConnectedAccounts.Request.UpdateIdSlugQuery(
                userId: userId,
                accountDisplayName: accountDisplayName,
                accountIdentifier: accountIdentifier,
                config: config,
                accessToken: accessToken,
                refreshToken: refreshToken,
                expiresAt: expiresAt,
                scopes: scopes,
                state: state
            )
        )
    }

    public func delete(supportsMultipleConnections: Bool? = nil, connectedAccountId: String? = nil) async throws(WorkOS.Failure) {
        try await self.contract.organizations.connectedAccounts.delete(
            id: self.id,
            slug: self.slug,
            WorkOSContracts2.Organizations.ConnectedAccounts.Request.DeleteQuery(supportsMultipleConnections: supportsMultipleConnections, connectedAccountId: connectedAccountId)
        )
    }
}
