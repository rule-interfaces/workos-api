public import JSON
public import WorkOS_Contracts_1
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Connect.Application {
    public struct ClientSecrets: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.Connect.Application {
    public var clientSecrets: WorkOS.Path.Connect.Application.ClientSecrets { .init(contract: contract, id: id) }
}

extension WorkOS.Path.Connect.Application.ClientSecrets {
    public func list() async throws(WorkOS.Failure) -> [WorkOSContracts1.Connect.Applications.ClientSecrets.Reply.List] {
        try await self.contract.connect.applications.clientSecrets.list(id: self.id)
    }

    public func create(_ request: JSON) async throws(WorkOS.Failure) -> WorkOS.NewConnectApplicationSecret { try await self.contract.connect.applications.clientSecrets.create(id: self.id, request) }
}
