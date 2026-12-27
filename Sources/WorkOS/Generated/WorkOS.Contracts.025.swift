import WorkOS_Contracts_1
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.AuditLogs {
    public struct Export: Sendable {
        package let contract: WorkOSContracts.API
        package let auditLogExportId: String
    }
}

extension WorkOS.Path.AuditLogs {
    public func export(_ auditLogExportId: String) -> WorkOS.Path.AuditLogs.Export { .init(contract: contract, auditLogExportId: auditLogExportId) }
}

extension WorkOS.Path.AuditLogs.Export {
    public func get() async throws(WorkOS.Failure) -> WorkOS.AuditLogExport { try await self.contract.auditLogs.exports.get(auditLogExportId: self.auditLogExportId) }
}
