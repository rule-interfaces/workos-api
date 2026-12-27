import WorkOS_Contracts_1
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Authorization.Group {
    public struct RoleAssignment: Sendable {
        package let contract: WorkOSContracts.API
        package let groupId: String
        package let roleAssignmentId: String
    }
}

extension WorkOS.Path.Authorization.Group {
    public func roleAssignment(_ roleAssignmentId: String) -> WorkOS.Path.Authorization.Group.RoleAssignment { .init(contract: contract, groupId: groupId, roleAssignmentId: roleAssignmentId) }
}

extension WorkOS.Path.Authorization.Group.RoleAssignment {
    public func get() async throws(WorkOS.Failure) -> WorkOS.GroupRoleAssignment {
        try await self.contract.authorization.groups.roleAssignments.get(groupId: self.groupId, roleAssignmentId: self.roleAssignmentId)
    }

    public func delete() async throws(WorkOS.Failure) { try await self.contract.authorization.groups.roleAssignments.delete(groupId: self.groupId, roleAssignmentId: self.roleAssignmentId) }
}
