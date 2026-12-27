public import WorkOS_Contracts_3
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.UserManagement.User {
    public struct AuthorizedApplications: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.UserManagement.User {
    public var authorizedApplications: WorkOS.Path.UserManagement.User.AuthorizedApplications { .init(contract: contract, id: id) }
}

extension WorkOS.Path.UserManagement.User.AuthorizedApplications {
    public func list(
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts3.UserManagement.Users.AuthorizedApplications.Request.ListQuery.Order? = nil,
        organizationId: String? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.AuthorizedConnectApplicationList {
        try await self.contract.userManagement.users.authorizedApplications.list(
            id: self.id,
            WorkOSContracts3.UserManagement.Users.AuthorizedApplications.Request.ListQuery(before: before, after: after, limit: limit, order: order, organizationId: organizationId)
        )
    }
}
