public import WorkOS_Contracts_1
public import WorkOS_Types

extension WorkOS.Path.Authorization.Organization.Role {
    public struct Permissions: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
        package let slug: String
    }
}

extension WorkOS.Path.Authorization.Organization.Role {
    public var permissions: WorkOS.Path.Authorization.Organization.Role.Permissions { .init(contract: contract, id: id, slug: slug) }
}

extension WorkOS.Path.Authorization.Organization.Role.Permissions {
    public func create(slug: String) async throws(WorkOS.Failure) -> WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Reply.Create {
        try await self.contract.authorization.organizations.roles.permissions.create(
            id: self.id,
            slug: self.slug,
            WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Request.Create(slug: slug)
        )
    }

    public func replace(permissions: [String]) async throws(WorkOS.Failure) -> WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Reply.Replace {
        try await self.contract.authorization.organizations.roles.permissions.replace(
            id: self.id,
            slug: self.slug,
            WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Request.Replace(permissions: permissions)
        )
    }
}
