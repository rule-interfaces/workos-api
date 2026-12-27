public import WorkOS_Contracts_1
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Authorization {
    public struct Roles: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.Authorization {
    public var roles: WorkOS.Path.Authorization.Roles { .init(contract: contract) }
}

extension WorkOS.Path.Authorization.Roles {
    public func list() async throws(WorkOS.Failure) -> WorkOS.RoleList { try await self.contract.authorization.roles.list() }

    public func create(slug: String, name: String, description: String? = nil, resourceTypeSlug: String? = nil) async throws(WorkOS.Failure) -> WorkOSContracts1.Authorization.Roles.Reply.Create {
        try await self.contract.authorization.roles.create(WorkOSContracts1.Authorization.Roles.Request.Create(slug: slug, name: name, description: description, resourceTypeSlug: resourceTypeSlug))
    }
}
