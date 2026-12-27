public import WorkOS_Contracts_3
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.UserManagement.User.EmailChange {
    public struct Send: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.UserManagement.User.EmailChange {
    public var send: WorkOS.Path.UserManagement.User.EmailChange.Send { .init(contract: contract, id: id) }
}

extension WorkOS.Path.UserManagement.User.EmailChange.Send {
    public func create(newEmail: String, locale: WorkOSContracts3.UserManagement.Users.EmailChange.Send.Request.Create.Locale? = nil) async throws(WorkOS.Failure) -> WorkOS.EmailChange {
        try await self.contract.userManagement.users.emailChange.send.create(id: self.id, WorkOSContracts3.UserManagement.Users.EmailChange.Send.Request.Create(newEmail: newEmail, locale: locale))
    }
}
