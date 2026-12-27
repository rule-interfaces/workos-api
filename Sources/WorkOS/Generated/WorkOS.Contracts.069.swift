public import WorkOS_Types

extension WorkOS.Path {
    public struct Client: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path {
    public var client: WorkOS.Path.Client { .init(contract: contract) }
}
