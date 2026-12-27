import WorkOS_Contracts_3
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.UserManagement.User {
    public struct DataProviders: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.UserManagement.User {
    public var dataProviders: WorkOS.Path.UserManagement.User.DataProviders { .init(contract: contract, id: id) }
}

extension WorkOS.Path.UserManagement.User.DataProviders {
    public func list(organizationId: String? = nil, supportsMultipleConnections: Bool? = nil) async throws(WorkOS.Failure) -> WorkOS.DataIntegrationsListResponse {
        try await self.contract.userManagement.users.dataProviders.list(
            id: self.id,
            WorkOSContracts3.UserManagement.Users.DataProviders.Request.ListQuery(organizationId: organizationId, supportsMultipleConnections: supportsMultipleConnections)
        )
    }
}
