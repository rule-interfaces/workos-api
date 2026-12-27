public import WorkOS_Types

extension WorkOS.Path.Authorization {
    public struct Groups: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.Authorization {
    public var groups: WorkOS.Path.Authorization.Groups { .init(contract: contract) }
}
