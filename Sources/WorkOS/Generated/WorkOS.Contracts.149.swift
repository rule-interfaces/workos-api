import WorkOS_Contracts_3
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.UserManagement {
    public struct PasswordResetStep: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.UserManagement {
    public func passwordReset(_ id: String) -> WorkOS.Path.UserManagement.PasswordResetStep { .init(contract: contract, id: id) }
}

extension WorkOS.Path.UserManagement.PasswordResetStep {
    public func get() async throws(WorkOS.Failure) -> WorkOS.PasswordReset { try await self.contract.userManagement.passwordReset.get(id: self.id) }
}
