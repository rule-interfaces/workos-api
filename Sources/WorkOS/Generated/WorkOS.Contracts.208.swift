import WorkOS_Contracts_2
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path {
    public struct DirectoryGroup: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path {
    public func directoryGroup(_ id: String) -> WorkOS.Path.DirectoryGroup { .init(contract: contract, id: id) }
}

extension WorkOS.Path.DirectoryGroup {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func get() async throws(WorkOS.Failure) -> WorkOS.DirectoryGroup { try await self.contract.directoryGroups.get(id: self.id) }
}
