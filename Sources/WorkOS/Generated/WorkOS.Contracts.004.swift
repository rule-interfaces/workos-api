public import WorkOS_Types

extension WorkOS.Path.Agents {
    public struct Claims: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.Agents {
    public var claims: WorkOS.Path.Agents.Claims { .init(contract: contract) }
}
