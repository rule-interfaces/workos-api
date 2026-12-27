public import WorkOS_Contracts_3
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.UserManagement {
    public struct AuthkitOauthResources: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.UserManagement {
    public var authkitOauthResources: WorkOS.Path.UserManagement.AuthkitOauthResources { .init(contract: contract) }
}

extension WorkOS.Path.UserManagement.AuthkitOauthResources {
    public func list(
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts3.UserManagement.AuthkitOauthResources.Request.ListQuery.Order? = nil
    ) async throws(WorkOS.Failure) -> WorkOSContracts3.UserManagement.AuthkitOauthResources.Reply.List {
        try await self.contract.userManagement.authkitOauthResources.list(
            WorkOSContracts3.UserManagement.AuthkitOauthResources.Request.ListQuery(before: before, after: after, limit: limit, order: order)
        )
    }

    public func create(uri: String, default: Bool? = nil) async throws(WorkOS.Failure) -> WorkOS.AuthkitOauthResource {
        try await self.contract.userManagement.authkitOauthResources.create(WorkOSContracts3.UserManagement.AuthkitOauthResources.Request.Create(uri: uri, default: `default`))
    }
}
