public import WorkOS_Types

extension WorkOS.Path {
    public struct AuditLogs: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path {
    public var auditLogs: WorkOS.Path.AuditLogs { .init(contract: contract) }
}
