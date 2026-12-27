public import WorkOS_Types

extension WorkOS.Path.Agents {
    public struct Credentials: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.Agents {
    public var credentials: WorkOS.Path.Agents.Credentials { .init(contract: contract) }
}
