public import WorkOS_Types

extension WorkOS.Path.UserManagement {
    public struct WaitlistEntries: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.UserManagement {
    public var waitlistEntries: WorkOS.Path.UserManagement.WaitlistEntries { .init(contract: contract) }
}
