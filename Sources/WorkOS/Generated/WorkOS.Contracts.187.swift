import WorkOS_Contracts_3
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Vault.V1.KvStep {
    public struct Versions: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.Vault.V1.KvStep {
    public var versions: WorkOS.Path.Vault.V1.KvStep.Versions { .init(contract: contract, id: id) }
}

extension WorkOS.Path.Vault.V1.KvStep.Versions {
    public func get() async throws(WorkOS.Failure) -> WorkOS.VersionListResponse { try await self.contract.vault.v1.kv.versions.get(id: self.id) }
}
