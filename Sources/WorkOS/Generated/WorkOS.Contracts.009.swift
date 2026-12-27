public import WorkOS_Contracts_1
public import WorkOS_Types

extension WorkOS.Path.Agents {
    public struct Registrations: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.Agents {
    public var registrations: WorkOS.Path.Agents.Registrations { .init(contract: contract) }
}

extension WorkOS.Path.Agents.Registrations {
    public func list(
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts1.Agents.Registrations.Request.ListQuery.Order? = nil,
        userId: String? = nil,
        organizationId: String? = nil
    ) async throws(WorkOS.Failure) -> WorkOSContracts1.Agents.Registrations.Reply.List {
        try await self.contract.agents.registrations.list(
            WorkOSContracts1.Agents.Registrations.Request.ListQuery(before: before, after: after, limit: limit, order: order, userId: userId, organizationId: organizationId)
        )
    }
}
