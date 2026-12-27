public import WorkOS_Contracts_1
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Authorization {
    public struct Resources: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.Authorization {
    public var resources: WorkOS.Path.Authorization.Resources { .init(contract: contract) }
}

extension WorkOS.Path.Authorization.Resources {
    public func list(
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts1.Authorization.Resources.Request.ListQuery.Order? = nil,
        organizationId: String? = nil,
        resourceTypeSlug: String? = nil,
        resourceExternalId: String? = nil,
        parentResourceId: String? = nil,
        parentResourceTypeSlug: String? = nil,
        parentExternalId: String? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.AuthorizationResourceList {
        try await self.contract.authorization.resources.list(
            WorkOSContracts1.Authorization.Resources.Request.ListQuery(
                before: before,
                after: after,
                limit: limit,
                order: order,
                organizationId: organizationId,
                resourceTypeSlug: resourceTypeSlug,
                resourceExternalId: resourceExternalId,
                parentResourceId: parentResourceId,
                parentResourceTypeSlug: parentResourceTypeSlug,
                parentExternalId: parentExternalId
            )
        )
    }

    public func create(
        externalId: String,
        name: String,
        resourceTypeSlug: String,
        organizationId: String,
        description: String? = nil,
        parentResourceId: String? = nil,
        parentResourceExternalId: String? = nil,
        parentResourceTypeSlug: String? = nil
    ) async throws(WorkOS.Failure) -> WorkOSContracts1.Authorization.Resources.Reply.Create {
        try await self.contract.authorization.resources.create(
            WorkOSContracts1.Authorization.Resources.Request.Create(
                externalId: externalId,
                name: name,
                resourceTypeSlug: resourceTypeSlug,
                organizationId: organizationId,
                description: description,
                parentResourceId: parentResourceId,
                parentResourceExternalId: parentResourceExternalId,
                parentResourceTypeSlug: parentResourceTypeSlug
            )
        )
    }
}
