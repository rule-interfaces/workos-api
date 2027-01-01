import WorkOS_Contracts_2
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path {
    public struct DirectoryUser: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path {
    public func directoryUser(_ id: String) -> WorkOS.Path.DirectoryUser { .init(contract: contract, id: id) }
}

extension WorkOS.Path.DirectoryUser {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(WorkOS.Failure) -> WorkOS.DirectoryUserWithGroups { try await self.contract.directoryUsers.get(id: self.id) }
}
