import WorkOS_Contracts_1
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Agents {
    public struct AgentInstance: Sendable {
        package let contract: WorkOSContracts.API
        package let agentInstanceId: String
    }
}

extension WorkOS.Path.Agents {
    public func agentInstance(_ agentInstanceId: String) -> WorkOS.Path.Agents.AgentInstance { .init(contract: contract, agentInstanceId: agentInstanceId) }
}

extension WorkOS.Path.Agents.AgentInstance {
    public func get() async throws(WorkOS.Failure) -> WorkOS.AgentInstance { try await self.contract.agents.instances.get(agentInstanceId: self.agentInstanceId) }

    public func delete() async throws(WorkOS.Failure) { try await self.contract.agents.instances.delete(agentInstanceId: self.agentInstanceId) }
}
