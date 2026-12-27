public import JSON
public import WorkOS_Contracts_1
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.AuditLogs.Action {
    public struct Schemas: Sendable {
        package let contract: WorkOSContracts.API
        package let actionName: String
    }
}

extension WorkOS.Path.AuditLogs.Action {
    public var schemas: WorkOS.Path.AuditLogs.Action.Schemas { .init(contract: contract, actionName: actionName) }
}

extension WorkOS.Path.AuditLogs.Action.Schemas {
    public func list(
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts1.AuditLogs.Actions.Schemas.Request.ListQuery.Order? = nil
    ) async throws(WorkOS.Failure) -> WorkOSContracts1.AuditLogs.Actions.Schemas.Reply.List {
        try await self.contract.auditLogs.actions.schemas.list(
            actionName: self.actionName,
            WorkOSContracts1.AuditLogs.Actions.Schemas.Request.ListQuery(before: before, after: after, limit: limit, order: order)
        )
    }

    public func create(targets: [WorkOS.AuditLogSchemaTarget], actor: WorkOS.AuditLogSchemaActor? = nil, metadata: JSON? = nil) async throws(WorkOS.Failure) -> WorkOS.AuditLogSchema {
        try await self.contract.auditLogs.actions.schemas.create(
            actionName: self.actionName,
            WorkOSContracts1.AuditLogs.Actions.Schemas.Request.Create(targets: targets, actor: actor, metadata: metadata)
        )
    }
}
