public import WorkOS_Contracts_3
public import WorkOS_Types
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
        _ query: WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request.UpdateIdSlugQueryHeadersQuery,
        _ headers: WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request.UpdateIdSlugQueryHeaders2,
        _ request: WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request.UpdateIdSlugQueryHeaders
    ) async throws(WorkOS.Failure) -> WorkOS.ConnectedAccount {
        try await self.contract.userManagement.users.connectedAccounts.update(id: self.id, slug: self.slug, query, headers, request)
    }

    public func update(
        _ query: WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request.UpdateIdSlugQueryRequestQuery,
        _ request: WorkOSContracts3.UserManagement.Users.ConnectedAccounts.Request.UpdateIdSlugQueryRequest
    ) async throws(WorkOS.Failure) -> WorkOS.ConnectedAccount {
        try await self.contract.userManagement.users.connectedAccounts.update(id: self.id, slug: self.slug, query, request)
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
