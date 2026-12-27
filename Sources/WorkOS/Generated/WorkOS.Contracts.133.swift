public import WorkOS_Types

extension WorkOS.Path.UserManagement.Users {
    public struct ExternalId: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.UserManagement.Users {
    public var externalId: WorkOS.Path.UserManagement.Users.ExternalId { .init(contract: contract) }
}
