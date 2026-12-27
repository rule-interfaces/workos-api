import WorkOS_Contracts_1
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Agents.AgentBlueprint.Tokens {
    public struct Validate: Sendable {
        package let contract: WorkOSContracts.API
        package let agentBlueprintId: String
    }
}

extension WorkOS.Path.Agents.AgentBlueprint.Tokens {
    public var validate: WorkOS.Path.Agents.AgentBlueprint.Tokens.Validate { .init(contract: contract, agentBlueprintId: agentBlueprintId) }
}

extension WorkOS.Path.Agents.AgentBlueprint.Tokens.Validate {
    public func create(agentAccessToken: String) async throws(WorkOS.Failure) -> WorkOS.AgentTokenValidation {
        try await self.contract.agents.blueprints.tokens.validate.create(
            agentBlueprintId: self.agentBlueprintId,
            WorkOSContracts1.Agents.Blueprints.Tokens.Validate.Request.Create(agentAccessToken: agentAccessToken)
        )
    }
}
