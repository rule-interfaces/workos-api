import WorkOS_Contracts_2
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Organization {
    public struct AuditLogsRetention: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.Organization {
    public var auditLogsRetention: WorkOS.Path.Organization.AuditLogsRetention { .init(contract: contract, id: id) }
}

extension WorkOS.Path.Organization.AuditLogsRetention {
    public func get() async throws(WorkOS.Failure) -> WorkOS.AuditLogsRetention { try await self.contract.organizations.auditLogsRetention.get(id: self.id) }

    public func replace(_ request: WorkOS.UpdateAuditLogsRetention) async throws(WorkOS.Failure) -> WorkOS.AuditLogsRetention {
        try await self.contract.organizations.auditLogsRetention.replace(id: self.id, request)
    }
}
