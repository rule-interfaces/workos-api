import WorkOS_Contracts_1
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Authorization {
    public struct Permission: Sendable {
        package let contract: WorkOSContracts.API
        package let slug: String
    }
}

extension WorkOS.Path.Authorization {
    public func permission(_ slug: String) -> WorkOS.Path.Authorization.Permission { .init(contract: contract, slug: slug) }
}

extension WorkOS.Path.Authorization.Permission {
    public func get() async throws(WorkOS.Failure) -> WorkOS.AuthorizationPermission { try await self.contract.authorization.permissions.get(slug: self.slug) }

    public func update(name: String? = nil, description: String? = nil) async throws(WorkOS.Failure) -> WorkOS.AuthorizationPermission {
        try await self.contract.authorization.permissions.update(slug: self.slug, WorkOSContracts1.Authorization.Permissions.Request.Update(name: name, description: description))
    }

    public func delete() async throws(WorkOS.Failure) { try await self.contract.authorization.permissions.delete(slug: self.slug) }
}
