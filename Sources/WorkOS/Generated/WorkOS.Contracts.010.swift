public import WorkOS_Contracts_1
public import WorkOS_Types

extension WorkOS.Path.Agents {
    public struct Sessions: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.Agents {
    public var sessions: WorkOS.Path.Agents.Sessions { .init(contract: contract) }
}

extension WorkOS.Path.Agents.Sessions {
    public func list(
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts1.Agents.Sessions.Request.ListQuery.Order? = nil,
        organizationId: String? = nil,
        agentBlueprintId: String? = nil,
        agentInstanceId: String? = nil
    ) async throws(WorkOS.Failure) -> WorkOSContracts1.Agents.Sessions.Reply.List {
        try await self.contract.agents.sessions.list(
            WorkOSContracts1.Agents.Sessions.Request.ListQuery(
                before: before,
                after: after,
                limit: limit,
                order: order,
                organizationId: organizationId,
                agentBlueprintId: agentBlueprintId,
                agentInstanceId: agentInstanceId
            )
        )
    }
}
