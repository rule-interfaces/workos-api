import WorkOS_Contracts_2
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Organization {
    public struct DataProviders: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.Organization {
    public var dataProviders: WorkOS.Path.Organization.DataProviders { .init(contract: contract, id: id) }
}

extension WorkOS.Path.Organization.DataProviders {
    public func list(supportsMultipleConnections: Bool? = nil) async throws(WorkOS.Failure) -> WorkOS.DataIntegrationsListResponse {
        try await self.contract.organizations.dataProviders.list(id: self.id, WorkOSContracts2.Organizations.DataProviders.Request.ListQuery(supportsMultipleConnections: supportsMultipleConnections))
    }
}
