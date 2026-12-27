import WorkOS_Contracts_2
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Directory {
    public struct Group: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
        package let groupId: String
    }
}

extension WorkOS.Path.Directory {
    public func group(_ groupId: String) -> WorkOS.Path.Directory.Group { .init(contract: contract, id: id, groupId: groupId) }
}

extension WorkOS.Path.Directory.Group {
    public func get() async throws(WorkOS.Failure) -> WorkOS.DirectoryGroup { try await self.contract.directories.groups.get(id: self.id, groupId: self.groupId) }
}
