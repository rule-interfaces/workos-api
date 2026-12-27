public import Form
public import WorkOS_Contracts_2
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path {
    public struct Organizations: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path {
    public var organizations: WorkOS.Path.Organizations { .init(contract: contract) }
}

extension WorkOS.Path.Organizations {
    public func list(
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts2.Organizations.Request.ListQuery.Order? = nil,
        domains: WorkOS.Joined<String>? = nil,
        search: String? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.OrganizationList {
        try await self.contract.organizations.list(WorkOSContracts2.Organizations.Request.ListQuery(before: before, after: after, limit: limit, order: order, domains: domains, search: search))
    }

    public func create(
        name: String,
        allowProfilesOutsideOrganization: Bool? = nil,
        domains: [String]? = nil,
        domainData: [WorkOS.OrganizationDomainData]? = nil,
        metadata: [String: String]? = nil,
        externalId: String? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.Organization {
        try await self.contract.organizations.create(
            WorkOSContracts2.Organizations.Request.Create(
                name: name,
                allowProfilesOutsideOrganization: allowProfilesOutsideOrganization,
                domains: domains,
                domainData: domainData,
                metadata: metadata,
                externalId: externalId
            )
        )
    }
}
