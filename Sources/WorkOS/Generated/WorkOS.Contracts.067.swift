public import WorkOS_Contracts_1
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Authorization {
    public struct Role: Sendable {
        package let contract: WorkOSContracts.API
        package let slug: String
    }
}

extension WorkOS.Path.Authorization {
    public func role(_ slug: String) -> WorkOS.Path.Authorization.Role { .init(contract: contract, slug: slug) }
}

extension WorkOS.Path.Authorization.Role {
    public func get() async throws(WorkOS.Failure) -> WorkOS.Role { try await self.contract.authorization.roles.get(slug: self.slug) }

    public func update(name: String? = nil, description: String? = nil) async throws(WorkOS.Failure) -> WorkOSContracts1.Authorization.Roles.Reply.Update {
        try await self.contract.authorization.roles.update(slug: self.slug, WorkOSContracts1.Authorization.Roles.Request.Update(name: name, description: description))
    }
}
