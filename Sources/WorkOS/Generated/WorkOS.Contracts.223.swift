public import WorkOS_Contracts_2
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Organization {
    public struct AuthorizedApplications: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.Organization {
    public var authorizedApplications: WorkOS.Path.Organization.AuthorizedApplications { .init(contract: contract, id: id) }
}

extension WorkOS.Path.Organization.AuthorizedApplications {
    public func list(
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts2.Organizations.AuthorizedApplications.Request.ListQuery.Order? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.OrganizationAuthorizedConnectApplicationList {
        try await self.contract.organizations.authorizedApplications.list(
            id: self.id,
            WorkOSContracts2.Organizations.AuthorizedApplications.Request.ListQuery(before: before, after: after, limit: limit, order: order)
        )
    }
}
