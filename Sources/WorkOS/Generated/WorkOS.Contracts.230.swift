public import WorkOS_Contracts_2
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Organization.Group {
    public struct OrganizationMemberships: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
        package let groupId: String
    }
}

extension WorkOS.Path.Organization.Group {
    public var organizationMemberships: WorkOS.Path.Organization.Group.OrganizationMemberships { .init(contract: contract, id: id, groupId: groupId) }
}

extension WorkOS.Path.Organization.Group.OrganizationMemberships {
    public func list(
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts2.Organizations.Groups.OrganizationMemberships.Request.ListQuery.Order? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.UserOrganizationMembershipBaseList {
        try await self.contract.organizations.groups.organizationMemberships.list(
            id: self.id,
            groupId: self.groupId,
            WorkOSContracts2.Organizations.Groups.OrganizationMemberships.Request.ListQuery(before: before, after: after, limit: limit, order: order)
        )
    }

    public func create(organizationMembershipId: String) async throws(WorkOS.Failure) -> WorkOS.Group {
        try await self.contract.organizations.groups.organizationMemberships.create(
            id: self.id,
            groupId: self.groupId,
            WorkOSContracts2.Organizations.Groups.OrganizationMemberships.Request.Create(organizationMembershipId: organizationMembershipId)
        )
    }

    public func update(add: [String]? = nil, remove: [String]? = nil) async throws(WorkOS.Failure) {
        try await self.contract.organizations.groups.organizationMemberships.update(
            id: self.id,
            groupId: self.groupId,
            WorkOSContracts2.Organizations.Groups.OrganizationMemberships.Request.Update(add: add, remove: remove)
        )
    }
}
