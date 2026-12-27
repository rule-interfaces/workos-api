import WorkOS_Contracts_3
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Vault.V1.Keys {
    public struct Rekey: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.Vault.V1.Keys {
    public var rekey: WorkOS.Path.Vault.V1.Keys.Rekey { .init(contract: contract) }
}

extension WorkOS.Path.Vault.V1.Keys.Rekey {
    public func create(context: [String: String], encryptedKeys: String) async throws(WorkOS.Failure) -> WorkOS.CreateDataKeyResponse {
        try await self.contract.vault.v1.keys.rekey.create(WorkOSContracts3.Vault.V1.Keys.Rekey.Request.Create(context: context, encryptedKeys: encryptedKeys))
    }
}
