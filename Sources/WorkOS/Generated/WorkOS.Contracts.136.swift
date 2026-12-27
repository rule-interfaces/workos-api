import WorkOS_Contracts_3
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.UserManagement.Users {
    public struct Identity: Sendable {
        package let contract: WorkOSContracts.API
        package let provider: String
        package let idpId: String
    }
}

extension WorkOS.Path.UserManagement.Users {
    public func identity(_ provider: String, _ idpId: String) -> WorkOS.Path.UserManagement.Users.Identity { .init(contract: contract, provider: provider, idpId: idpId) }
}

extension WorkOS.Path.UserManagement.Users.Identity {
    public func get() async throws(WorkOS.Failure) -> WorkOS.User { try await self.contract.userManagement.users.identities.get(provider: self.provider, idpId: self.idpId) }
}
