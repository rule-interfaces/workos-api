public import WorkOS_Contracts_3
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.UserManagement {
    public struct RedirectUris: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.UserManagement {
    public var redirectUris: WorkOS.Path.UserManagement.RedirectUris { .init(contract: contract) }
}

extension WorkOS.Path.UserManagement.RedirectUris {
    public func list(
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts3.UserManagement.RedirectUris.Request.ListQuery.Order? = nil
    ) async throws(WorkOS.Failure) -> WorkOSContracts3.UserManagement.RedirectUris.Reply.List {
        try await self.contract.userManagement.redirectUris.list(WorkOSContracts3.UserManagement.RedirectUris.Request.ListQuery(before: before, after: after, limit: limit, order: order))
    }

    public func create(uri: String) async throws(WorkOS.Failure) -> WorkOS.RedirectUri {
        try await self.contract.userManagement.redirectUris.create(WorkOSContracts3.UserManagement.RedirectUris.Request.Create(uri: uri))
    }
}
