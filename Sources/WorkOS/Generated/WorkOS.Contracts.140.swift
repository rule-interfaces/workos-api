import WorkOS_Contracts_3
public import WorkOS_Types

extension WorkOS.Path.UserManagement {
    public struct CorsOrigin: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.UserManagement {
    public func corsOrigin(_ id: String) -> WorkOS.Path.UserManagement.CorsOrigin { .init(contract: contract, id: id) }
}

extension WorkOS.Path.UserManagement.CorsOrigin {
    public func delete() async throws(WorkOS.Failure) { try await self.contract.userManagement.corsOrigins.delete(id: self.id) }
}
