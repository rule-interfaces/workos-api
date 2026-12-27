public import WorkOS_Contracts_2
public import WorkOS_Types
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
        _ headers: WorkOSContracts2.Organizations.ConnectedAccounts.Request.UpdateIdSlugHeaders2,
        _ request: WorkOSContracts2.Organizations.ConnectedAccounts.Request.UpdateIdSlugHeaders
    ) async throws(WorkOS.Failure) -> WorkOS.ConnectedAccount {
        try await self.contract.organizations.connectedAccounts.update(id: self.id, slug: self.slug, headers, request)
    }

    public func update(
        _ query: WorkOSContracts2.Organizations.ConnectedAccounts.Request.UpdateIdSlugQuery2,
        _ request: WorkOSContracts2.Organizations.ConnectedAccounts.Request.UpdateIdSlugQuery
    ) async throws(WorkOS.Failure) -> WorkOS.ConnectedAccount {
        try await self.contract.organizations.connectedAccounts.update(id: self.id, slug: self.slug, query, request)
    }

    public func delete(supportsMultipleConnections: Bool? = nil, connectedAccountId: String? = nil) async throws(WorkOS.Failure) {
        try await self.contract.organizations.connectedAccounts.delete(
            id: self.id,
            slug: self.slug,
            WorkOSContracts2.Organizations.ConnectedAccounts.Request.DeleteQuery(supportsMultipleConnections: supportsMultipleConnections, connectedAccountId: connectedAccountId)
        )
    }
}
