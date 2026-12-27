public import WorkOS_Contracts_3
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.UserManagement.User.EmailVerification {
    public struct Send: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.UserManagement.User.EmailVerification {
    public var send: WorkOS.Path.UserManagement.User.EmailVerification.Send { .init(contract: contract, id: id) }
}

extension WorkOS.Path.UserManagement.User.EmailVerification.Send {
    public func create(locale: WorkOSContracts3.UserManagement.Users.EmailVerification.Send.Request.Create.Locale? = nil) async throws(WorkOS.Failure) -> WorkOS.SendVerificationEmailResponse {
        try await self.contract.userManagement.users.emailVerification.send.create(id: self.id, WorkOSContracts3.UserManagement.Users.EmailVerification.Send.Request.Create(locale: locale))
    }
}
