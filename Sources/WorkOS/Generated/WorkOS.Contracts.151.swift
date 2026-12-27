import WorkOS_Contracts_3
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.UserManagement {
    public struct RedirectUri: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.UserManagement {
    public func redirectUri(_ id: String) -> WorkOS.Path.UserManagement.RedirectUri { .init(contract: contract, id: id) }
}

extension WorkOS.Path.UserManagement.RedirectUri {
    public func get() async throws(WorkOS.Failure) -> WorkOS.RedirectUri { try await self.contract.userManagement.redirectUris.get(id: self.id) }

    public func update(default: Bool? = nil) async throws(WorkOS.Failure) -> WorkOS.RedirectUri {
        try await self.contract.userManagement.redirectUris.update(id: self.id, WorkOSContracts3.UserManagement.RedirectUris.Request.Update(default: `default`))
    }

    public func delete() async throws(WorkOS.Failure) { try await self.contract.userManagement.redirectUris.delete(id: self.id) }
}
