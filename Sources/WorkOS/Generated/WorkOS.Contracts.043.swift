public import WorkOS_Contracts_1
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Authorization.Group {
    public struct RoleAssignments: Sendable {
        package let contract: WorkOSContracts.API
        package let groupId: String
    }
}

extension WorkOS.Path.Authorization.Group {
    public var roleAssignments: WorkOS.Path.Authorization.Group.RoleAssignments { .init(contract: contract, groupId: groupId) }
}

extension WorkOS.Path.Authorization.Group.RoleAssignments {
    public func list(
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts1.Authorization.Groups.RoleAssignments.Request.ListQuery.Order? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.GroupRoleAssignmentList {
        try await self.contract.authorization.groups.roleAssignments.list(
            groupId: self.groupId,
            WorkOSContracts1.Authorization.Groups.RoleAssignments.Request.ListQuery(before: before, after: after, limit: limit, order: order)
        )
    }

    public func create(roleSlug: String, resourceId: String? = nil, resourceExternalId: String? = nil, resourceTypeSlug: String? = nil) async throws(WorkOS.Failure) -> WorkOS.GroupRoleAssignment {
        try await self.contract.authorization.groups.roleAssignments.create(
            groupId: self.groupId,
            WorkOSContracts1.Authorization.Groups.RoleAssignments.Request.Create(roleSlug: roleSlug, resourceId: resourceId, resourceExternalId: resourceExternalId, resourceTypeSlug: resourceTypeSlug)
        )
    }

    public func replace(roleAssignments: [WorkOS.ReplaceGroupRoleAssignmentEntry]) async throws(WorkOS.Failure) -> WorkOS.GroupRoleAssignmentList {
        try await self.contract.authorization.groups.roleAssignments.replace(
            groupId: self.groupId,
            WorkOSContracts1.Authorization.Groups.RoleAssignments.Request.Replace(roleAssignments: roleAssignments)
        )
    }

    public func update(add: [WorkOS.ReplaceGroupRoleAssignmentEntry]? = nil, remove: [WorkOS.ReplaceGroupRoleAssignmentEntry]? = nil) async throws(WorkOS.Failure) {
        try await self.contract.authorization.groups.roleAssignments.update(groupId: self.groupId, WorkOSContracts1.Authorization.Groups.RoleAssignments.Request.Update(add: add, remove: remove))
    }

    public func delete(roleSlug: String, resourceId: String? = nil, resourceExternalId: String? = nil, resourceTypeSlug: String? = nil) async throws(WorkOS.Failure) {
        try await self.contract.authorization.groups.roleAssignments.delete(
            groupId: self.groupId,
            WorkOSContracts1.Authorization.Groups.RoleAssignments.Request.DeleteGroupIdRequest(
                roleSlug: roleSlug,
                resourceId: resourceId,
                resourceExternalId: resourceExternalId,
                resourceTypeSlug: resourceTypeSlug
            )
        )
    }
}
