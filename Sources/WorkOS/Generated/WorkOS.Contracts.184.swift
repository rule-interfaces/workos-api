import WorkOS_Contracts_3
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Vault.V1 {
    public struct Key: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.Vault.V1 {
    public func key(_ id: String) -> WorkOS.Path.Vault.V1.Key { .init(contract: contract, id: id) }
}

extension WorkOS.Path.Vault.V1.Key {
    public func get() async throws(WorkOS.Failure) -> WorkOS.VaultKey { try await self.contract.vault.v1.keys.get(id: self.id) }

    public func update(rotationPeriod: Int64) async throws(WorkOS.Failure) -> WorkOS.UpdateVaultKeyResponse {
        try await self.contract.vault.v1.keys.update(id: self.id, WorkOSContracts3.Vault.V1.Keys.Request.Update(rotationPeriod: rotationPeriod))
    }

    public func delete() async throws(WorkOS.Failure) -> WorkOS.DeleteVaultKeyResponse { try await self.contract.vault.v1.keys.delete(id: self.id) }
}
