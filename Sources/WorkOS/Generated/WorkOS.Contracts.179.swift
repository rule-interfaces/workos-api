import WorkOS_Contracts_3
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Vault.V1.Keys {
    public struct Metadata: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.Vault.V1.Keys {
    public var metadata: WorkOS.Path.Vault.V1.Keys.Metadata { .init(contract: contract) }
}

extension WorkOS.Path.Vault.V1.Keys.Metadata {
    public func replace(keyContext: [String: String]) async throws(WorkOS.Failure) -> [String: WorkOS.VaultKey] {
        try await self.contract.vault.v1.keys.metadata.replace(WorkOSContracts3.Vault.V1.Keys.Metadata.Request.Replace(keyContext: keyContext))
    }
}
