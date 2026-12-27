import WorkOS_Contracts_3
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.UserManagement {
    public struct OrganizationMembership: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.UserManagement {
    public func organizationMembership(_ id: String) -> WorkOS.Path.UserManagement.OrganizationMembership { .init(contract: contract, id: id) }
}

extension WorkOS.Path.UserManagement.OrganizationMembership {
    public func get() async throws(WorkOS.Failure) -> WorkOS.UserOrganizationMembership { try await self.contract.userManagement.organizationMemberships.get(id: self.id) }

    public func update(roleSlug: String? = nil, roleSlugs: [String]? = nil) async throws(WorkOS.Failure) -> WorkOS.UserOrganizationMembership {
        try await self.contract.userManagement.organizationMemberships.update(
            id: self.id,
            WorkOSContracts3.UserManagement.OrganizationMemberships.Request.Update(roleSlug: roleSlug, roleSlugs: roleSlugs)
        )
    }

    public func delete() async throws(WorkOS.Failure) { try await self.contract.userManagement.organizationMemberships.delete(id: self.id) }
}
