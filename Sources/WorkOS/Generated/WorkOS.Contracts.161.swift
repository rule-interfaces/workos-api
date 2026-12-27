public import Coder
public import IETF_RFC_3339
public import WorkOS_Contracts_3
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.UserManagement.User {
    public struct ApiKeys: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.UserManagement.User {
    public var apiKeys: WorkOS.Path.UserManagement.User.ApiKeys { .init(contract: contract, id: id) }
}

extension WorkOS.Path.UserManagement.User.ApiKeys {
    public func list(
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts3.UserManagement.Users.ApiKeys.Request.ListQuery.Order? = nil,
        organizationId: String? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.UserApiKeyList {
        try await self.contract.userManagement.users.apiKeys.list(
            id: self.id,
            WorkOSContracts3.UserManagement.Users.ApiKeys.Request.ListQuery(before: before, after: after, limit: limit, order: order, organizationId: organizationId)
        )
    }

    public func create(
        name: String,
        organizationId: String,
        permissions: [String]? = nil,
        expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.UserApiKeyWithValue {
        try await self.contract.userManagement.users.apiKeys.create(
            id: self.id,
            WorkOSContracts3.UserManagement.Users.ApiKeys.Request.Create(name: name, organizationId: organizationId, permissions: permissions, expiresAt: expiresAt)
        )
    }
}
