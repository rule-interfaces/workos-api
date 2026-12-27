public import WorkOS_Contracts_3
public import WorkOS_Types

extension WorkOS.Path.UserManagement {
    public struct OrganizationMemberships: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.UserManagement {
    public var organizationMemberships: WorkOS.Path.UserManagement.OrganizationMemberships { .init(contract: contract) }
}

extension WorkOS.Path.UserManagement.OrganizationMemberships {
    public func list(
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts3.UserManagement.OrganizationMemberships.Request.ListQuery.Order? = nil,
        organizationId: String? = nil,
        statuses: WorkOS.Joined<WorkOSContracts3.UserManagement.OrganizationMemberships.Request.ListQuery.Statuses>? = nil,
        userId: String? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.UserOrganizationMembershipList {
        try await self.contract.userManagement.organizationMemberships.list(
            WorkOSContracts3.UserManagement.OrganizationMemberships.Request.ListQuery(
                before: before,
                after: after,
                limit: limit,
                order: order,
                organizationId: organizationId,
                statuses: statuses,
                userId: userId
            )
        )
    }

    public func create(
        userId: String,
        organizationId: String,
        roleSlug: String? = nil,
        roleSlugs: [String]? = nil
    ) async throws(WorkOS.Failure) -> WorkOSContracts3.UserManagement.OrganizationMemberships.Reply.Create {
        try await self.contract.userManagement.organizationMemberships.create(
            WorkOSContracts3.UserManagement.OrganizationMemberships.Request.Create(userId: userId, organizationId: organizationId, roleSlug: roleSlug, roleSlugs: roleSlugs)
        )
    }
}
