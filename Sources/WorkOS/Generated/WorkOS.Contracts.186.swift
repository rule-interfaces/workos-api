import WorkOS_Contracts_3
public import WorkOS_Types

extension WorkOS.Path.Vault.V1.KvStep {
    public struct Metadata: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.Vault.V1.KvStep {
    public var metadata: WorkOS.Path.Vault.V1.KvStep.Metadata { .init(contract: contract, id: id) }
}

extension WorkOS.Path.Vault.V1.KvStep.Metadata {
    public func get() async throws(WorkOS.Failure) -> WorkOS.VaultObjectWithoutValue { try await self.contract.vault.v1.kv.metadata.get(id: self.id) }
}
