import WorkOS_Contracts_3
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Vault.V1 {
    public struct Keys: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.Vault.V1 {
    public var keys: WorkOS.Path.Vault.V1.Keys { .init(contract: contract) }
}

extension WorkOS.Path.Vault.V1.Keys {
    public func get(limit: Int64? = nil, before: String? = nil, after: String? = nil, search: String? = nil) async throws(WorkOS.Failure) -> WorkOS.VaultKeyListResponse {
        try await self.contract.vault.v1.keys.get(WorkOSContracts3.Vault.V1.Keys.Request.GetQuery(limit: limit, before: before, after: after, search: search))
    }
}
