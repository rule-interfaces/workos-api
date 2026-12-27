public import WorkOS_Contracts_3
public import WorkOS_Types

extension WorkOS.Path.UserManagement.User {
    public struct Sessions: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.UserManagement.User {
    public var sessions: WorkOS.Path.UserManagement.User.Sessions { .init(contract: contract, id: id) }
}

extension WorkOS.Path.UserManagement.User.Sessions {
    public func list(
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts3.UserManagement.Users.Sessions.Request.ListQuery.Order? = nil
    ) async throws(WorkOS.Failure) -> WorkOSContracts3.UserManagement.Users.Sessions.Reply.List {
        try await self.contract.userManagement.users.sessions.list(
            id: self.id,
            WorkOSContracts3.UserManagement.Users.Sessions.Request.ListQuery(before: before, after: after, limit: limit, order: order)
        )
    }
}
