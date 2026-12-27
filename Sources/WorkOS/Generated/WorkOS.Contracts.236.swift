public import WorkOS_Types

extension WorkOS.Path.ProtectedResource {
    public struct AgentBlueprints: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.ProtectedResource {
    public var agentBlueprints: WorkOS.Path.ProtectedResource.AgentBlueprints { .init(contract: contract, id: id) }
}
