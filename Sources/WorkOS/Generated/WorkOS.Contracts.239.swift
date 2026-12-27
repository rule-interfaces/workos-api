import WorkOS_Contracts_2
public import WorkOS_Types

extension WorkOS.Path.ProtectedResource {
    public struct AgentBlueprint: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
        package let agentBlueprintId: String
    }
}

extension WorkOS.Path.ProtectedResource {
    public func agentBlueprint(_ agentBlueprintId: String) -> WorkOS.Path.ProtectedResource.AgentBlueprint { .init(contract: contract, id: id, agentBlueprintId: agentBlueprintId) }
}

extension WorkOS.Path.ProtectedResource.AgentBlueprint {
    public func replace() async throws(WorkOS.Failure) { try await self.contract.protectedResources.agentBlueprints.replace(id: self.id, agentBlueprintId: self.agentBlueprintId) }

    public func delete() async throws(WorkOS.Failure) { try await self.contract.protectedResources.agentBlueprints.delete(id: self.id, agentBlueprintId: self.agentBlueprintId) }
}
