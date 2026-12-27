public import WorkOS_Contracts_1
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Authorization.Organization {
    public struct Roles: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.Authorization.Organization {
    public var roles: WorkOS.Path.Authorization.Organization.Roles { .init(contract: contract, id: id) }
}

extension WorkOS.Path.Authorization.Organization.Roles {
    public func list() async throws(WorkOS.Failure) -> WorkOS.RoleList { try await self.contract.authorization.organizations.roles.list(id: self.id) }

    public func create(
        name: String,
        slug: String? = nil,
        description: String? = nil,
        resourceTypeSlug: String? = nil
    ) async throws(WorkOS.Failure) -> WorkOSContracts1.Authorization.Organizations.Roles.Reply.Create {
        try await self.contract.authorization.organizations.roles.create(
            id: self.id,
            WorkOSContracts1.Authorization.Organizations.Roles.Request.Create(name: name, slug: slug, description: description, resourceTypeSlug: resourceTypeSlug)
        )
    }
}
