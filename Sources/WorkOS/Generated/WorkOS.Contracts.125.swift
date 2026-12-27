public import Coder
public import Email
public import WorkOS_Contracts_3
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.UserManagement {
    public struct PasswordReset: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.UserManagement {
    public var passwordReset: WorkOS.Path.UserManagement.PasswordReset { .init(contract: contract) }
}

extension WorkOS.Path.UserManagement.PasswordReset {
    public func create(
        email: Coder::Coder.Text<Email::Email.Address>,
        locale: WorkOSContracts3.UserManagement.PasswordReset.Request.Create.Locale? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.PasswordReset {
        try await self.contract.userManagement.passwordReset.create(WorkOSContracts3.UserManagement.PasswordReset.Request.Create(email: email, locale: locale))
    }
}
