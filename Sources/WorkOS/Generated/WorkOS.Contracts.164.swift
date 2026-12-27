public import WorkOS_Types

extension WorkOS.Path.UserManagement.User {
    public struct ConnectedAccounts: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.UserManagement.User {
    public var connectedAccounts: WorkOS.Path.UserManagement.User.ConnectedAccounts { .init(contract: contract, id: id) }
}
