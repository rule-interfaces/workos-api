public import WorkOS_Contracts_3
public import WorkOS_Types

extension WorkOS.Path.UserManagement.User.EmailChange {
    public struct Confirm: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.UserManagement.User.EmailChange {
    public var confirm: WorkOS.Path.UserManagement.User.EmailChange.Confirm { .init(contract: contract, id: id) }
}

extension WorkOS.Path.UserManagement.User.EmailChange.Confirm {
    public func create(code: String) async throws(WorkOS.Failure) -> WorkOSContracts3.UserManagement.Users.EmailChange.Confirm.Reply.Create {
        try await self.contract.userManagement.users.emailChange.confirm.create(id: self.id, WorkOSContracts3.UserManagement.Users.EmailChange.Confirm.Request.Create(code: code))
    }
}
