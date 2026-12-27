import WorkOS_Contracts_3
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.UserManagement.User.EmailVerification {
    public struct Confirm: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.UserManagement.User.EmailVerification {
    public var confirm: WorkOS.Path.UserManagement.User.EmailVerification.Confirm { .init(contract: contract, id: id) }
}

extension WorkOS.Path.UserManagement.User.EmailVerification.Confirm {
    public func create(code: String) async throws(WorkOS.Failure) -> WorkOS.VerifyEmailResponse {
        try await self.contract.userManagement.users.emailVerification.confirm.create(id: self.id, WorkOSContracts3.UserManagement.Users.EmailVerification.Confirm.Request.Create(code: code))
    }
}
