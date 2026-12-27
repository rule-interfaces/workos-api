public import WorkOS_Types

extension WorkOS.Path.UserManagement.Users {
    public struct Identities: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.UserManagement.Users {
    public var identities: WorkOS.Path.UserManagement.Users.Identities { .init(contract: contract) }
}
