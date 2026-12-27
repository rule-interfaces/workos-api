public import Coder
public import IETF_RFC_3339
public import WorkOS_Contracts_2
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Organization {
    public struct ApiKeys: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.Organization {
    public var apiKeys: WorkOS.Path.Organization.ApiKeys { .init(contract: contract, id: id) }
}

extension WorkOS.Path.Organization.ApiKeys {
    public func list(
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts2.Organizations.ApiKeys.Request.ListQuery.Order? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.OrganizationApiKeyList {
        try await self.contract.organizations.apiKeys.list(id: self.id, WorkOSContracts2.Organizations.ApiKeys.Request.ListQuery(before: before, after: after, limit: limit, order: order))
    }

    public func create(name: String, permissions: [String]? = nil, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) async throws(WorkOS.Failure) -> WorkOS.OrganizationApiKeyWithValue {
        try await self.contract.organizations.apiKeys.create(id: self.id, WorkOSContracts2.Organizations.ApiKeys.Request.Create(name: name, permissions: permissions, expiresAt: expiresAt))
    }
}
