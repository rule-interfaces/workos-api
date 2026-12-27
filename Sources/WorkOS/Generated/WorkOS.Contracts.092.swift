public import WorkOS_Types

extension WorkOS.Path {
    public struct Portal: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path {
    public var portal: WorkOS.Path.Portal { .init(contract: contract) }
}
