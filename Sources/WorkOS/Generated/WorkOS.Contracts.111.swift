public import WorkOS_Types

extension WorkOS.Path {
    public struct UserManagement: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path {
    public var userManagement: WorkOS.Path.UserManagement { .init(contract: contract) }
}
