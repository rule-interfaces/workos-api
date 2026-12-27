import WorkOS_Contracts_3
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Vault.V1.Keys {
    public struct DataKey: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.Vault.V1.Keys {
    public var dataKey: WorkOS.Path.Vault.V1.Keys.DataKey { .init(contract: contract) }
}

extension WorkOS.Path.Vault.V1.Keys.DataKey {
    public func create(context: [String: String]) async throws(WorkOS.Failure) -> WorkOS.CreateDataKeyResponse {
        try await self.contract.vault.v1.keys.dataKey.create(WorkOSContracts3.Vault.V1.Keys.DataKey.Request.Create(context: context))
    }
}
