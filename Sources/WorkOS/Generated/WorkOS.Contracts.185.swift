import WorkOS_Contracts_3
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Vault.V1 {
    public struct KvStep: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.Vault.V1 {
    public func kv(_ id: String) -> WorkOS.Path.Vault.V1.KvStep { .init(contract: contract, id: id) }
}

extension WorkOS.Path.Vault.V1.KvStep {
    public func get() async throws(WorkOS.Failure) -> WorkOS.VaultObject { try await self.contract.vault.v1.kv.get(id: self.id) }

    public func update(value: String, versionCheck: String? = nil) async throws(WorkOS.Failure) -> WorkOS.VaultObjectWithoutValue {
        try await self.contract.vault.v1.kv.update(id: self.id, WorkOSContracts3.Vault.V1.Kv.Request.Update(value: value, versionCheck: versionCheck))
    }

    public func delete(versionCheck: String? = nil) async throws(WorkOS.Failure) -> WorkOS.DeleteVaultObjectResponse {
        try await self.contract.vault.v1.kv.delete(id: self.id, WorkOSContracts3.Vault.V1.Kv.Request.DeleteQuery(versionCheck: versionCheck))
    }
}
