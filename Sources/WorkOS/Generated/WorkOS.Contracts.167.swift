import WorkOS_Contracts_3
public import WorkOS_Types

extension WorkOS.Path.UserManagement.User.PendingAuths {
    public struct Revoke: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.UserManagement.User.PendingAuths {
    public var revoke: WorkOS.Path.UserManagement.User.PendingAuths.Revoke { .init(contract: contract, id: id) }
}

extension WorkOS.Path.UserManagement.User.PendingAuths.Revoke {
    public func create(types: [String]) async throws(WorkOS.Failure) {
        try await self.contract.userManagement.users.pendingAuths.revoke.create(id: self.id, WorkOSContracts3.UserManagement.Users.PendingAuths.Revoke.Request.Create(types: types))
    }
}
