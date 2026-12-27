public import WorkOS_Contracts_1
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Agents {
    public struct AgentBlueprint: Sendable {
        package let contract: WorkOSContracts.API
        package let agentBlueprintId: String
    }
}

extension WorkOS.Path.Agents {
    public func agentBlueprint(_ agentBlueprintId: String) -> WorkOS.Path.Agents.AgentBlueprint { .init(contract: contract, agentBlueprintId: agentBlueprintId) }
}

extension WorkOS.Path.Agents.AgentBlueprint {
    public func get() async throws(WorkOS.Failure) -> WorkOS.AgentBlueprint { try await self.contract.agents.blueprints.get(agentBlueprintId: self.agentBlueprintId) }

    public func update(
        name: String? = nil,
        description: String? = nil,
        permissionsEnforcement: WorkOSContracts1.Agents.Blueprints.Request.Update.PermissionsEnforcement? = nil,
        allowedAuthMethods: [WorkOSContracts1.Agents.Blueprints.Request.Update.AllowedAuthMethods]? = nil,
        revokeExistingGrants: Bool? = nil,
        permissions: [WorkOSContracts1.Agents.Blueprints.Request.Update.Permissions]? = nil,
        connectors: [WorkOSContracts1.Agents.Blueprints.Request.Update.Connectors]? = nil,
        invocableBy: WorkOSContracts1.Agents.Blueprints.Request.Update.InvocableBy? = nil,
        invocableAs: WorkOSContracts1.Agents.Blueprints.Request.Update.InvocableAs? = nil,
        sessionSettings: WorkOSContracts1.Agents.Blueprints.Request.Update.SessionSettings? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.AgentBlueprint {
        try await self.contract.agents.blueprints.update(
            agentBlueprintId: self.agentBlueprintId,
            WorkOSContracts1.Agents.Blueprints.Request.Update(
                name: name,
                description: description,
                permissionsEnforcement: permissionsEnforcement,
                allowedAuthMethods: allowedAuthMethods,
                revokeExistingGrants: revokeExistingGrants,
                permissions: permissions,
                connectors: connectors,
                invocableBy: invocableBy,
                invocableAs: invocableAs,
                sessionSettings: sessionSettings
            )
        )
    }

    public func delete() async throws(WorkOS.Failure) { try await self.contract.agents.blueprints.delete(agentBlueprintId: self.agentBlueprintId) }
}
