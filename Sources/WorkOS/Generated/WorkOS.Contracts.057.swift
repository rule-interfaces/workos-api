public import WorkOS_Contracts_1
public import WorkOS_Types

extension WorkOS.Path.Authorization.Organization {
    public struct Role: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
        package let slug: String
    }
}

extension WorkOS.Path.Authorization.Organization {
    public func role(_ slug: String) -> WorkOS.Path.Authorization.Organization.Role { .init(contract: contract, id: id, slug: slug) }
}

extension WorkOS.Path.Authorization.Organization.Role {
    public func get() async throws(WorkOS.Failure) -> WorkOSContracts1.Authorization.Organizations.Roles.Reply.Get {
        try await self.contract.authorization.organizations.roles.get(id: self.id, slug: self.slug)
    }

    public func update(name: String? = nil, description: String? = nil) async throws(WorkOS.Failure) -> WorkOSContracts1.Authorization.Organizations.Roles.Reply.Update {
        try await self.contract.authorization.organizations.roles.update(
            id: self.id,
            slug: self.slug,
            WorkOSContracts1.Authorization.Organizations.Roles.Request.Update(name: name, description: description)
        )
    }

    public func delete() async throws(WorkOS.Failure) { try await self.contract.authorization.organizations.roles.delete(id: self.id, slug: self.slug) }
}
