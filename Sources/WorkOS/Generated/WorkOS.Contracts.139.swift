import WorkOS_Contracts_3
public import WorkOS_Types

extension WorkOS.Path.UserManagement {
    public struct AuthkitOauthResource: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.UserManagement {
    public func authkitOauthResource(_ id: String) -> WorkOS.Path.UserManagement.AuthkitOauthResource { .init(contract: contract, id: id) }
}

extension WorkOS.Path.UserManagement.AuthkitOauthResource {
    public func delete() async throws(WorkOS.Failure) { try await self.contract.userManagement.authkitOauthResources.delete(id: self.id) }
}
