import WorkOS_Contracts_3
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Vault.V1.Keys {
    public struct Decrypt: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.Vault.V1.Keys {
    public var decrypt: WorkOS.Path.Vault.V1.Keys.Decrypt { .init(contract: contract) }
}

extension WorkOS.Path.Vault.V1.Keys.Decrypt {
    public func create(keys: String) async throws(WorkOS.Failure) -> WorkOS.DecryptResponse {
        try await self.contract.vault.v1.keys.decrypt.create(WorkOSContracts3.Vault.V1.Keys.Decrypt.Request.Create(keys: keys))
    }
}
