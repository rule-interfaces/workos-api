import WorkOS_Contracts_2
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Directory {
    public struct User: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
        package let userId: String
    }
}

extension WorkOS.Path.Directory {
    public func user(_ userId: String) -> WorkOS.Path.Directory.User { .init(contract: contract, id: id, userId: userId) }
}

extension WorkOS.Path.Directory.User {
    public func get() async throws(WorkOS.Failure) -> WorkOS.DirectoryUser { try await self.contract.directories.users.get(id: self.id, userId: self.userId) }
}
