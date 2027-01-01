import WorkOS_Contracts_1
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.AuditLogs {
    public struct Events: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.AuditLogs {
    public var events: WorkOS.Path.AuditLogs.Events { .init(contract: contract) }
}

extension WorkOS.Path.AuditLogs.Events {
    public func create(organizationId: String, event: WorkOS.AuditLogEvent, idempotencyKey: String? = nil) async throws(WorkOS.Failure) -> WorkOS.AuditLogEventCreateResponse {
        try await self.contract.auditLogs.events.create(
            WorkOSContracts1.AuditLogs.Events.Request.CreateHeaders(idempotencyKey: idempotencyKey),
            WorkOSContracts1.AuditLogs.Events.Request.Create(organizationId: organizationId, event: event)
        )
    }
}
