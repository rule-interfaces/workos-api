import WorkOS_Contracts_1
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Connect {
    public struct Application: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.Connect {
    public func application(_ id: String) -> WorkOS.Path.Connect.Application { .init(contract: contract, id: id) }
}

extension WorkOS.Path.Connect.Application {
    public func get() async throws(WorkOS.Failure) -> WorkOS.ConnectApplication { try await self.contract.connect.applications.get(id: self.id) }

    public func update(
        name: String? = nil,
        description: String? = nil,
        scopes: [String]? = nil,
        redirectUris: [WorkOS.RedirectUriInput]? = nil,
        corsOrigins: [String]? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.ConnectApplication {
        try await self.contract.connect.applications.update(
            id: self.id,
            WorkOSContracts1.Connect.Applications.Request.Update(name: name, description: description, scopes: scopes, redirectUris: redirectUris, corsOrigins: corsOrigins)
        )
    }

    public func delete() async throws(WorkOS.Failure) { try await self.contract.connect.applications.delete(id: self.id) }
}
