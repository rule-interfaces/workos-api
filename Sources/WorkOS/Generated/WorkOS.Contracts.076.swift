import WorkOS_Contracts_1
public import WorkOS_Types

extension WorkOS.Path.Connect {
    public struct ClientSecret: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.Connect {
    public func clientSecret(_ id: String) -> WorkOS.Path.Connect.ClientSecret { .init(contract: contract, id: id) }
}

extension WorkOS.Path.Connect.ClientSecret {
    public func delete() async throws(WorkOS.Failure) { try await self.contract.connect.clientSecrets.delete(id: self.id) }
}
