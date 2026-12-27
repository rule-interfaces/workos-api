import WorkOS_Contracts_3
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.UserManagement.Invitations {
    public struct Token: Sendable {
        package let contract: WorkOSContracts.API
        package let token: String
    }
}

extension WorkOS.Path.UserManagement.Invitations {
    public func token(_ token: String) -> WorkOS.Path.UserManagement.Invitations.Token { .init(contract: contract, token: token) }
}

extension WorkOS.Path.UserManagement.Invitations.Token {
    public func get() async throws(WorkOS.Failure) -> WorkOS.UserInvite { try await self.contract.userManagement.invitations.byToken.get(token: self.token) }
}
