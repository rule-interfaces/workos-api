public import WorkOS_Types

extension WorkOS.Path {
    public struct ApiKeys: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path {
    public var apiKeys: WorkOS.Path.ApiKeys { .init(contract: contract) }
}
