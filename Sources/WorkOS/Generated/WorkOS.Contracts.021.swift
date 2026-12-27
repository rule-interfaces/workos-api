public import WorkOS_Contracts_1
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
    public func create(
        _ headers: WorkOSContracts1.AuditLogs.Events.Request.CreateHeaders,
        _ request: WorkOSContracts1.AuditLogs.Events.Request.Create
    ) async throws(WorkOS.Failure) -> WorkOS.AuditLogEventCreateResponse {
        try await self.contract.auditLogs.events.create(headers, request)
    }
}
