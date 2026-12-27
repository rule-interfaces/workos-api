public import WorkOS_Types

extension WorkOS.Path {
    public struct Authorization: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path {
    public var authorization: WorkOS.Path.Authorization { .init(contract: contract) }
}
