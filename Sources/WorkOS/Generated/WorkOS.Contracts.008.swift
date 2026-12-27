public import WorkOS_Contracts_1
public import WorkOS_Types

extension WorkOS.Path.Agents {
    public struct Instances: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.Agents {
    public var instances: WorkOS.Path.Agents.Instances { .init(contract: contract) }
}

extension WorkOS.Path.Agents.Instances {
    public func list(
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts1.Agents.Instances.Request.ListQuery.Order? = nil,
        organizationId: String? = nil,
        agentBlueprintId: String? = nil
    ) async throws(WorkOS.Failure) -> WorkOSContracts1.Agents.Instances.Reply.List {
        try await self.contract.agents.instances.list(
            WorkOSContracts1.Agents.Instances.Request.ListQuery(before: before, after: after, limit: limit, order: order, organizationId: organizationId, agentBlueprintId: agentBlueprintId)
        )
    }
}
