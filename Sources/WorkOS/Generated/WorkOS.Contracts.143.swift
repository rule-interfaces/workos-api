import WorkOS_Contracts_3
public import WorkOS_Types

extension WorkOS.Path.UserManagement {
    public struct LogoutUri: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.UserManagement {
    public func logoutUri(_ id: String) -> WorkOS.Path.UserManagement.LogoutUri { .init(contract: contract, id: id) }
}

extension WorkOS.Path.UserManagement.LogoutUri {
    public func delete() async throws(WorkOS.Failure) { try await self.contract.userManagement.logoutUris.delete(id: self.id) }
}
