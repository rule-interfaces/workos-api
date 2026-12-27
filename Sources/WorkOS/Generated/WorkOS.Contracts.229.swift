import WorkOS_Contracts_2
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Organization {
    public struct Group: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
        package let groupId: String
    }
}

extension WorkOS.Path.Organization {
    public func group(_ groupId: String) -> WorkOS.Path.Organization.Group { .init(contract: contract, id: id, groupId: groupId) }
}

extension WorkOS.Path.Organization.Group {
    public func get() async throws(WorkOS.Failure) -> WorkOS.Group { try await self.contract.organizations.groups.get(id: self.id, groupId: self.groupId) }

    public func update(name: String? = nil, description: String? = nil) async throws(WorkOS.Failure) -> WorkOS.Group {
        try await self.contract.organizations.groups.update(id: self.id, groupId: self.groupId, WorkOSContracts2.Organizations.Groups.Request.Update(name: name, description: description))
    }

    public func delete() async throws(WorkOS.Failure) { try await self.contract.organizations.groups.delete(id: self.id, groupId: self.groupId) }
}
