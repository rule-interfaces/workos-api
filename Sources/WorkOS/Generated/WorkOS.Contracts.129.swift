public import WorkOS_Types

extension WorkOS.Path.UserManagement {
    public struct Sessions: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.UserManagement {
    public var sessions: WorkOS.Path.UserManagement.Sessions { .init(contract: contract) }
}
