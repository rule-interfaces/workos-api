public import WorkOS_Contracts_1
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Authorization.Organization {
    public struct ExternalResource: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
        package let resourceTypeSlug: String
        package let externalId: String
    }
}

extension WorkOS.Path.Authorization.Organization {
    public func externalResource(_ resourceTypeSlug: String, _ externalId: String) -> WorkOS.Path.Authorization.Organization.ExternalResource {
        .init(contract: contract, id: id, resourceTypeSlug: resourceTypeSlug, externalId: externalId)
    }
}

extension WorkOS.Path.Authorization.Organization.ExternalResource {
    public func get() async throws(WorkOS.Failure) -> WorkOS.AuthorizationResource {
        try await self.contract.authorization.organizations.resources.get(id: self.id, resourceTypeSlug: self.resourceTypeSlug, externalId: self.externalId)
    }

    public func update(
        name: String? = nil,
        description: String? = nil,
        parentResourceId: String? = nil,
        parentResourceExternalId: String? = nil,
        parentResourceTypeSlug: String? = nil
    ) async throws(WorkOS.Failure) -> WorkOSContracts1.Authorization.Organizations.Resources.Reply.Update {
        try await self.contract.authorization.organizations.resources.update(
            id: self.id,
            resourceTypeSlug: self.resourceTypeSlug,
            externalId: self.externalId,
            WorkOSContracts1.Authorization.Organizations.Resources.Request.Update(
                name: name,
                description: description,
                parentResourceId: parentResourceId,
                parentResourceExternalId: parentResourceExternalId,
                parentResourceTypeSlug: parentResourceTypeSlug
            )
        )
    }

    public func delete(cascadeDelete: Bool? = nil) async throws(WorkOS.Failure) {
        try await self.contract.authorization.organizations.resources.delete(
            id: self.id,
            resourceTypeSlug: self.resourceTypeSlug,
            externalId: self.externalId,
            WorkOSContracts1.Authorization.Organizations.Resources.Request.DeleteQuery(cascadeDelete: cascadeDelete)
        )
    }
}
