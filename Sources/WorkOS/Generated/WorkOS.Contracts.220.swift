public import WorkOS_Contracts_2
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Organization {
    public struct DataIntegrationConfigurations: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.Organization {
    public var dataIntegrationConfigurations: WorkOS.Path.Organization.DataIntegrationConfigurations { .init(contract: contract, id: id) }
}

extension WorkOS.Path.Organization.DataIntegrationConfigurations {
    public func list(
        ownership: WorkOSContracts2.Organizations.DataIntegrationConfigurations.Request.ListQuery.Ownership? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.DataIntegrationConfigurationListResponse {
        try await self.contract.organizations.dataIntegrationConfigurations.list(id: self.id, WorkOSContracts2.Organizations.DataIntegrationConfigurations.Request.ListQuery(ownership: ownership))
    }
}
