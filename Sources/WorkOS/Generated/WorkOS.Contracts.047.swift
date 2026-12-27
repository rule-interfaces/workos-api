public import WorkOS_Contracts_1
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Authorization.OrganizationMembership {
    public struct RoleAssignments: Sendable {
        package let contract: WorkOSContracts.API
        package let organizationMembershipId: String
    }
}

extension WorkOS.Path.Authorization.OrganizationMembership {
    public var roleAssignments: WorkOS.Path.Authorization.OrganizationMembership.RoleAssignments { .init(contract: contract, organizationMembershipId: organizationMembershipId) }
}

extension WorkOS.Path.Authorization.OrganizationMembership.RoleAssignments {
    public func list(
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts1.Authorization.OrganizationMemberships.RoleAssignments.Request.ListQuery.Order? = nil,
        resourceId: String? = nil,
        resourceExternalId: String? = nil,
        resourceTypeSlug: String? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.UserRoleAssignmentList {
        try await self.contract.authorization.organizationMemberships.roleAssignments.list(
            organizationMembershipId: self.organizationMembershipId,
            WorkOSContracts1.Authorization.OrganizationMemberships.RoleAssignments.Request.ListQuery(
                before: before,
                after: after,
                limit: limit,
                order: order,
                resourceId: resourceId,
                resourceExternalId: resourceExternalId,
                resourceTypeSlug: resourceTypeSlug
            )
        )
    }

    public func create(roleSlug: String, resourceId: String? = nil, resourceExternalId: String? = nil, resourceTypeSlug: String? = nil) async throws(WorkOS.Failure) -> WorkOS.UserRoleAssignment {
        try await self.contract.authorization.organizationMemberships.roleAssignments.create(
            organizationMembershipId: self.organizationMembershipId,
            WorkOSContracts1.Authorization.OrganizationMemberships.RoleAssignments.Request.Create(
                roleSlug: roleSlug,
                resourceId: resourceId,
                resourceExternalId: resourceExternalId,
                resourceTypeSlug: resourceTypeSlug
            )
        )
    }

    public func update(add: [WorkOS.PatchRoleAssignmentEntry]? = nil, remove: [WorkOS.PatchRoleAssignmentEntry]? = nil) async throws(WorkOS.Failure) {
        try await self.contract.authorization.organizationMemberships.roleAssignments.update(
            organizationMembershipId: self.organizationMembershipId,
            WorkOSContracts1.Authorization.OrganizationMemberships.RoleAssignments.Request.Update(add: add, remove: remove)
        )
    }

    public func delete(roleSlug: String, resourceId: String? = nil, resourceExternalId: String? = nil, resourceTypeSlug: String? = nil) async throws(WorkOS.Failure) {
        try await self.contract.authorization.organizationMemberships.roleAssignments.delete(
            organizationMembershipId: self.organizationMembershipId,
            WorkOSContracts1.Authorization.OrganizationMemberships.RoleAssignments.Request.DeleteOrganizationMembershipIdRequest(
                roleSlug: roleSlug,
                resourceId: resourceId,
                resourceExternalId: resourceExternalId,
                resourceTypeSlug: resourceTypeSlug
            )
        )
    }
}
