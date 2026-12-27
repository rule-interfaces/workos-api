import WorkOS_Contracts_1
public import WorkOS_Types

extension WorkOS.Path.Authorization.OrganizationMembership {
    public struct RoleAssignment: Sendable {
        package let contract: WorkOSContracts.API
        package let organizationMembershipId: String
        package let roleAssignmentId: String
    }
}

extension WorkOS.Path.Authorization.OrganizationMembership {
    public func roleAssignment(_ roleAssignmentId: String) -> WorkOS.Path.Authorization.OrganizationMembership.RoleAssignment {
        .init(contract: contract, organizationMembershipId: organizationMembershipId, roleAssignmentId: roleAssignmentId)
    }
}

extension WorkOS.Path.Authorization.OrganizationMembership.RoleAssignment {
    public func delete() async throws(WorkOS.Failure) {
        try await self.contract.authorization.organizationMemberships.roleAssignments.delete(organizationMembershipId: self.organizationMembershipId, roleAssignmentId: self.roleAssignmentId)
    }
}
