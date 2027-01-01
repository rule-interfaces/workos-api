public import Coder
public import IETF_RFC_3339
public import JSON
public import WorkOS_Contracts_3
public import WorkOS_Types_1

extension WorkOS.Path.UserManagement.User {
    public struct ConnectedAccount: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
        package let slug: String
    }
}

extension WorkOS.Path.UserManagement.User {
    public func connectedAccount(_ slug: String) -> WorkOS.Path.UserManagement.User.ConnectedAccount { .init(contract: contract, id: id, slug: slug) }
}

extension WorkOS.Path.UserManagement.User.ConnectedAccount {
    public func get(organizationId: String? = nil, supportsMultipleConnections: Bool? = nil, connectedAccountId: String? = nil) async throws(WorkOS.Failure) -> WorkOS.ConnectedAccount {
        try await self.contract.userManagement.users.connectedAccounts.get(
            id: self.id,
            slug: self.slug,
            WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request.GetQuery(
                organizationId: organizationId,
                supportsMultipleConnections: supportsMultipleConnections,
                connectedAccountId: connectedAccountId
            )
        )
    }

    public func update(
        organizationId: String? = nil,
        accountDisplayName: String? = nil,
        accountIdentifier: String? = nil,
        config: [String: String]? = nil,
        accessToken: String? = nil,
        refreshToken: String? = nil,
        expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        scopes: [String]? = nil,
        state: WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request.UpdateIdSlugQueryHeaders.State? = nil,
        metadata: JSON? = nil,
        connectionIntent: String? = nil,
        idempotencyKey: String? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.ConnectedAccount {
        try await self.contract.userManagement.users.connectedAccounts.update(
            id: self.id,
            slug: self.slug,
            WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request.UpdateIdSlugQueryHeadersQuery(organizationId: organizationId),
            WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request.UpdateIdSlugQueryHeaders2(idempotencyKey: idempotencyKey),
            WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request.UpdateIdSlugQueryHeaders(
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
        organizationId: String? = nil,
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
        state: WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request.UpdateIdSlugQueryRequest.State? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.ConnectedAccount {
        try await self.contract.userManagement.users.connectedAccounts.update(
            id: self.id,
            slug: self.slug,
            WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request.UpdateIdSlugQueryRequestQuery(
                organizationId: organizationId,
                supportsMultipleConnections: supportsMultipleConnections,
                connectedAccountId: connectedAccountId,
                connectionIntent: connectionIntent
            ),
            WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request.UpdateIdSlugQueryRequest(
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

    public func delete(organizationId: String? = nil, supportsMultipleConnections: Bool? = nil, connectedAccountId: String? = nil) async throws(WorkOS.Failure) {
        try await self.contract.userManagement.users.connectedAccounts.delete(
            id: self.id,
            slug: self.slug,
            WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request.DeleteQuery(
                organizationId: organizationId,
                supportsMultipleConnections: supportsMultipleConnections,
                connectedAccountId: connectedAccountId
            )
        )
    }
}
