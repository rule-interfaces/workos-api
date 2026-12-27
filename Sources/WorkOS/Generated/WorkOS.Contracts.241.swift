public import WorkOS_Contracts_2
public import WorkOS_Types

extension WorkOS.Path.ProtectedResource {
    public struct Permission: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
        package let permissionSlug: String
    }
}

extension WorkOS.Path.ProtectedResource {
    public func permission(_ permissionSlug: String) -> WorkOS.Path.ProtectedResource.Permission { .init(contract: contract, id: id, permissionSlug: permissionSlug) }
}

extension WorkOS.Path.ProtectedResource.Permission {
    public func replace(kind: WorkOSContracts2.ProtectedResources.Permissions.Request.Replace.Kind) async throws(WorkOS.Failure) {
        try await self.contract.protectedResources.permissions.replace(id: self.id, permissionSlug: self.permissionSlug, WorkOSContracts2.ProtectedResources.Permissions.Request.Replace(kind: kind))
    }

    public func delete() async throws(WorkOS.Failure) { try await self.contract.protectedResources.permissions.delete(id: self.id, permissionSlug: self.permissionSlug) }
}
