public import WorkOS_Contracts_3
public import WorkOS_Types

extension WorkOS.Path.UserManagement.OrganizationMembership {
    public struct Deactivate: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.UserManagement.OrganizationMembership {
    public var deactivate: WorkOS.Path.UserManagement.OrganizationMembership.Deactivate { .init(contract: contract, id: id) }
}

extension WorkOS.Path.UserManagement.OrganizationMembership.Deactivate {
    public func replace() async throws(WorkOS.Failure) -> WorkOSContracts3.UserManagement.OrganizationMemberships.Deactivate.Reply.Replace {
        try await self.contract.userManagement.organizationMemberships.deactivate.replace(id: self.id)
    }
}
