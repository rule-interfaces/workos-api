public import Coder
public import IETF_RFC_3339
public import WorkOS_Contracts_3
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Vault.V1 {
    public struct Kv: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.Vault.V1 {
    public var kv: WorkOS.Path.Vault.V1.Kv { .init(contract: contract) }
}

extension WorkOS.Path.Vault.V1.Kv {
    public func get(
        limit: Int64? = nil,
        before: String? = nil,
        after: String? = nil,
        order: WorkOSContracts3.Vault.V1.Kv.Request.GetQuery.Order? = nil,
        search: String? = nil,
        updatedAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.VaultObjectList {
        try await self.contract.vault.v1.kv.get(WorkOSContracts3.Vault.V1.Kv.Request.GetQuery(limit: limit, before: before, after: after, order: order, search: search, updatedAfter: updatedAfter))
    }

    public func create(keyContext: [String: String], name: String, value: String) async throws(WorkOS.Failure) -> WorkOS.VaultObjectMetadata {
        try await self.contract.vault.v1.kv.create(WorkOSContracts3.Vault.V1.Kv.Request.Create(keyContext: keyContext, name: name, value: value))
    }
}
