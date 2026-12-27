public import WorkOS_Contracts_1
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Authorization {
    public struct Resource: Sendable {
        package let contract: WorkOSContracts.API
        package let resourceId: String
    }
}

extension WorkOS.Path.Authorization {
    public func resource(_ resourceId: String) -> WorkOS.Path.Authorization.Resource { .init(contract: contract, resourceId: resourceId) }
}

extension WorkOS.Path.Authorization.Resource {
    public func get() async throws(WorkOS.Failure) -> WorkOS.AuthorizationResource { try await self.contract.authorization.resources.get(resourceId: self.resourceId) }

    public func update(
        name: String? = nil,
        description: String? = nil,
        parentResourceId: String? = nil,
        parentResourceExternalId: String? = nil,
        parentResourceTypeSlug: String? = nil
    ) async throws(WorkOS.Failure) -> WorkOSContracts1.Authorization.Resources.Reply.Update {
        try await self.contract.authorization.resources.update(
            resourceId: self.resourceId,
            WorkOSContracts1.Authorization.Resources.Request.Update(
                name: name,
                description: description,
                parentResourceId: parentResourceId,
                parentResourceExternalId: parentResourceExternalId,
                parentResourceTypeSlug: parentResourceTypeSlug
            )
        )
    }

    public func delete(cascadeDelete: Bool? = nil) async throws(WorkOS.Failure) {
        try await self.contract.authorization.resources.delete(resourceId: self.resourceId, WorkOSContracts1.Authorization.Resources.Request.DeleteQuery(cascadeDelete: cascadeDelete))
    }
}
