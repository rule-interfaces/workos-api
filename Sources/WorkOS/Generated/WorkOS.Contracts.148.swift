public import WorkOS_Contracts_3
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.UserManagement.OrganizationMembership {
    public struct Groups: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.UserManagement.OrganizationMembership {
    public var groups: WorkOS.Path.UserManagement.OrganizationMembership.Groups { .init(contract: contract, id: id) }
}

extension WorkOS.Path.UserManagement.OrganizationMembership.Groups {
    public func list(
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts3.UserManagement.OrganizationMemberships.Groups.Request.ListQuery.Order? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.GroupList {
        try await self.contract.userManagement.organizationMemberships.groups.list(
            id: self.id,
            WorkOSContracts3.UserManagement.OrganizationMemberships.Groups.Request.ListQuery(before: before, after: after, limit: limit, order: order)
        )
    }
}
