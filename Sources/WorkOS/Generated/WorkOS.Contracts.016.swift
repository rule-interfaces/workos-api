import WorkOS_Contracts_1
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Agents {
    public struct AgentInstanceSession: Sendable {
        package let contract: WorkOSContracts.API
        package let agentInstanceSessionId: String
    }
}

extension WorkOS.Path.Agents {
    public func agentInstanceSession(_ agentInstanceSessionId: String) -> WorkOS.Path.Agents.AgentInstanceSession { .init(contract: contract, agentInstanceSessionId: agentInstanceSessionId) }
}

extension WorkOS.Path.Agents.AgentInstanceSession {
    public func get() async throws(WorkOS.Failure) -> WorkOS.AgentInstanceSession { try await self.contract.agents.sessions.get(agentInstanceSessionId: self.agentInstanceSessionId) }

    public func revoke() async throws(WorkOS.Failure) -> WorkOS.AgentInstanceSession { try await self.contract.agents.sessions.revoke(agentInstanceSessionId: self.agentInstanceSessionId) }
}
