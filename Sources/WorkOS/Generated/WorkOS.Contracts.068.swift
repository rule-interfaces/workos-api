public import WorkOS_Contracts_1
public import WorkOS_Types

extension WorkOS.Path.Authorization.Role {
    public struct Permissions: Sendable {
        package let contract: WorkOSContracts.API
        package let slug: String
    }
}

extension WorkOS.Path.Authorization.Role {
    public var permissions: WorkOS.Path.Authorization.Role.Permissions { .init(contract: contract, slug: slug) }
}

extension WorkOS.Path.Authorization.Role.Permissions {
    public func create(slug: String) async throws(WorkOS.Failure) -> WorkOSContracts1.Authorization.Roles.Permissions.Reply.Create {
        try await self.contract.authorization.roles.permissions.create(slug: self.slug, WorkOSContracts1.Authorization.Roles.Permissions.Request.Create(slug: slug))
    }

    public func replace(permissions: [String]) async throws(WorkOS.Failure) -> WorkOSContracts1.Authorization.Roles.Permissions.Reply.Replace {
        try await self.contract.authorization.roles.permissions.replace(slug: self.slug, WorkOSContracts1.Authorization.Roles.Permissions.Request.Replace(permissions: permissions))
    }
}
