public import WorkOS_Types

extension WorkOS.Path.Authorization {
    public struct Organizations: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.Authorization {
    public var organizations: WorkOS.Path.Authorization.Organizations { .init(contract: contract) }
}
