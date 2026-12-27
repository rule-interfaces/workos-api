import WorkOS_Contracts_3
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.UserManagement.PasswordReset {
    public struct Confirm: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.UserManagement.PasswordReset {
    public var confirm: WorkOS.Path.UserManagement.PasswordReset.Confirm { .init(contract: contract) }
}

extension WorkOS.Path.UserManagement.PasswordReset.Confirm {
    public func create(token: String, newPassword: String) async throws(WorkOS.Failure) -> WorkOS.ResetPasswordResponse {
        try await self.contract.userManagement.passwordReset.confirm.create(WorkOSContracts3.UserManagement.PasswordReset.Confirm.Request.Create(token: token, newPassword: newPassword))
    }
}
