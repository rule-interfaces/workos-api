public import WorkOS_Contracts_3
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.UserManagement {
    public struct LogoutUris: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.UserManagement {
    public var logoutUris: WorkOS.Path.UserManagement.LogoutUris { .init(contract: contract) }
}

extension WorkOS.Path.UserManagement.LogoutUris {
    public func list(
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts3.UserManagement.LogoutUris.Request.ListQuery.Order? = nil
    ) async throws(WorkOS.Failure) -> WorkOSContracts3.UserManagement.LogoutUris.Reply.List {
        try await self.contract.userManagement.logoutUris.list(WorkOSContracts3.UserManagement.LogoutUris.Request.ListQuery(before: before, after: after, limit: limit, order: order))
    }

    public func create(uri: String) async throws(WorkOS.Failure) -> WorkOS.LogoutUri {
        try await self.contract.userManagement.logoutUris.create(WorkOSContracts3.UserManagement.LogoutUris.Request.Create(uri: uri))
    }
}
