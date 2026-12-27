public import WorkOS_Types

extension WorkOS.Path.AuditLogs {
    public struct Action: Sendable {
        package let contract: WorkOSContracts.API
        package let actionName: String
    }
}

extension WorkOS.Path.AuditLogs {
    public func action(_ actionName: String) -> WorkOS.Path.AuditLogs.Action { .init(contract: contract, actionName: actionName) }
}
