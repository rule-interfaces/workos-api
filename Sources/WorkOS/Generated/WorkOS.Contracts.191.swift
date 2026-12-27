public import Coder
public import IETF_RFC_3339
import WorkOS_Contracts_1
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path {
    public struct ApiKey: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path {
    public func apiKey(_ id: String) -> WorkOS.Path.ApiKey { .init(contract: contract, id: id) }
}

extension WorkOS.Path.ApiKey {
    public func delete() async throws(WorkOS.Failure) { try await self.contract.apiKeys.delete(id: self.id) }

    public func expire(expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) async throws(WorkOS.Failure) -> WorkOS.ApiKey {
        try await self.contract.apiKeys.expire(id: self.id, WorkOSContracts1.ApiKeys.Request.Expire(expiresAt: expiresAt))
    }
}
