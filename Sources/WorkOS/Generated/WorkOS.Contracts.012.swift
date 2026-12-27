public import WorkOS_Contracts_1
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Agents.AgentBlueprint {
    public struct Tokens: Sendable {
        package let contract: WorkOSContracts.API
        package let agentBlueprintId: String
    }
}

extension WorkOS.Path.Agents.AgentBlueprint {
    public var tokens: WorkOS.Path.Agents.AgentBlueprint.Tokens { .init(contract: contract, agentBlueprintId: agentBlueprintId) }
}

extension WorkOS.Path.Agents.AgentBlueprint.Tokens {
    public func callAsFunction(_ request: WorkOSContracts1.Agents.Blueprints.Tokens.RequestValues.CallAsFunctionBody) async throws(WorkOS.Failure) -> WorkOS.AgentToken {
        try await self.contract.agents.blueprints.tokens(agentBlueprintId: self.agentBlueprintId, request)
    }
}
