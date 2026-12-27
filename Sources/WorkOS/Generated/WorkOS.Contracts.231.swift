import WorkOS_Contracts_2
public import WorkOS_Types

extension WorkOS.Path.Organization.Group {
    public struct OrganizationMembership: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
        package let groupId: String
        package let omId: String
    }
}

extension WorkOS.Path.Organization.Group {
    public func organizationMembership(_ omId: String) -> WorkOS.Path.Organization.Group.OrganizationMembership { .init(contract: contract, id: id, groupId: groupId, omId: omId) }
}

extension WorkOS.Path.Organization.Group.OrganizationMembership {
    public func delete() async throws(WorkOS.Failure) { try await self.contract.organizations.groups.organizationMemberships.delete(id: self.id, groupId: self.groupId, omId: self.omId) }
}
