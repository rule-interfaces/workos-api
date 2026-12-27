import WorkOS_Contracts_1
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Authorization.Organization {
    public struct DefaultRole: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.Authorization.Organization {
    public var defaultRole: WorkOS.Path.Authorization.Organization.DefaultRole { .init(contract: contract, id: id) }
}

extension WorkOS.Path.Authorization.Organization.DefaultRole {
    public func get() async throws(WorkOS.Failure) -> WorkOS.Role { try await self.contract.authorization.organizations.defaultRole.get(id: self.id) }

    public func replace(roleSlug: String) async throws(WorkOS.Failure) -> WorkOS.Role {
        try await self.contract.authorization.organizations.defaultRole.replace(id: self.id, WorkOSContracts1.Authorization.Organizations.DefaultRole.Request.Replace(roleSlug: roleSlug))
    }
}
