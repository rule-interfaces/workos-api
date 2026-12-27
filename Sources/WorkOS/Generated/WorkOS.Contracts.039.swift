public import WorkOS_Contracts_1
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Authorization {
    public struct Permissions: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.Authorization {
    public var permissions: WorkOS.Path.Authorization.Permissions { .init(contract: contract) }
}

extension WorkOS.Path.Authorization.Permissions {
    public func list(
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts1.Authorization.Permissions.Request.ListQuery.Order? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.AuthorizationPermissionList {
        try await self.contract.authorization.permissions.list(WorkOSContracts1.Authorization.Permissions.Request.ListQuery(before: before, after: after, limit: limit, order: order))
    }

    public func create(
        slug: String,
        name: String,
        description: String? = nil,
        resourceTypeSlug: String? = nil
    ) async throws(WorkOS.Failure) -> WorkOSContracts1.Authorization.Permissions.Reply.Create {
        try await self.contract.authorization.permissions.create(
            WorkOSContracts1.Authorization.Permissions.Request.Create(slug: slug, name: name, description: description, resourceTypeSlug: resourceTypeSlug)
        )
    }
}
