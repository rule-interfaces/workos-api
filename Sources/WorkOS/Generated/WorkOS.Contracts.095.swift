public import WorkOS_Contracts_2
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path {
    public struct ProtectedResources: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path {
    public var protectedResources: WorkOS.Path.ProtectedResources { .init(contract: contract) }
}

extension WorkOS.Path.ProtectedResources {
    public func list(
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts2.ProtectedResources.Request.ListQuery.Order? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.ProtectedResourceList {
        try await self.contract.protectedResources.list(WorkOSContracts2.ProtectedResources.Request.ListQuery(before: before, after: after, limit: limit, order: order))
    }

    public func create(
        name: String,
        kind: WorkOSContracts2.ProtectedResources.Request.Create.Kind,
        permissions: [WorkOSContracts2.ProtectedResources.Request.Create.Permissions]? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.ProtectedResource {
        try await self.contract.protectedResources.create(WorkOSContracts2.ProtectedResources.Request.Create(name: name, kind: kind, permissions: permissions))
    }
}
