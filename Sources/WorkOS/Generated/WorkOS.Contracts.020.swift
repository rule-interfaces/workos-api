public import WorkOS_Contracts_1
public import WorkOS_Types

extension WorkOS.Path.AuditLogs {
    public struct Actions: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.AuditLogs {
    public var actions: WorkOS.Path.AuditLogs.Actions { .init(contract: contract) }
}

extension WorkOS.Path.AuditLogs.Actions {
    public func list(
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts1.AuditLogs.Actions.Request.ListQuery.Order? = nil
    ) async throws(WorkOS.Failure) -> WorkOSContracts1.AuditLogs.Actions.Reply.List {
        try await self.contract.auditLogs.actions.list(WorkOSContracts1.AuditLogs.Actions.Request.ListQuery(before: before, after: after, limit: limit, order: order))
    }
}
