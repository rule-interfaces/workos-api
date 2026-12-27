import WorkOS_Contracts_2
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Organization {
    public struct AuditLogConfiguration: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.Organization {
    public var auditLogConfiguration: WorkOS.Path.Organization.AuditLogConfiguration { .init(contract: contract, id: id) }
}

extension WorkOS.Path.Organization.AuditLogConfiguration {
    public func get() async throws(WorkOS.Failure) -> WorkOS.AuditLogConfiguration { try await self.contract.organizations.auditLogConfiguration.get(id: self.id) }
}
