import WorkOS_Contracts_1
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Authorization.Organization.Role {
    public struct Permission: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
        package let slug: String
        package let permissionSlug: String
    }
}

extension WorkOS.Path.Authorization.Organization.Role {
    public func permission(_ permissionSlug: String) -> WorkOS.Path.Authorization.Organization.Role.Permission { .init(contract: contract, id: id, slug: slug, permissionSlug: permissionSlug) }
}

extension WorkOS.Path.Authorization.Organization.Role.Permission {
    public func delete() async throws(WorkOS.Failure) -> WorkOS.Role {
        try await self.contract.authorization.organizations.roles.permissions.delete(id: self.id, slug: self.slug, permissionSlug: self.permissionSlug)
    }
}
