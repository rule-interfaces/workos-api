public import WorkOS_Types

extension WorkOS.Path.UserManagement.User {
    public struct PendingAuths: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.UserManagement.User {
    public var pendingAuths: WorkOS.Path.UserManagement.User.PendingAuths { .init(contract: contract, id: id) }
}
