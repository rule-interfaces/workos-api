import WorkOS_Contracts_3
public import WorkOS_Types

extension WorkOS.Path.Vault.V1.Kv {
    public struct NameStep: Sendable {
        package let contract: WorkOSContracts.API
        package let name: String
    }
}

extension WorkOS.Path.Vault.V1.Kv {
    public func name(_ name: String) -> WorkOS.Path.Vault.V1.Kv.NameStep { .init(contract: contract, name: name) }
}

extension WorkOS.Path.Vault.V1.Kv.NameStep {
    public func get() async throws(WorkOS.Failure) -> WorkOS.VaultObject { try await self.contract.vault.v1.kv.name.get(name: self.name) }
}
