import WorkOS_Contracts_3
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.UserManagement.OrganizationMembership {
    public struct Reactivate: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.UserManagement.OrganizationMembership {
    public var reactivate: WorkOS.Path.UserManagement.OrganizationMembership.Reactivate { .init(contract: contract, id: id) }
}

extension WorkOS.Path.UserManagement.OrganizationMembership.Reactivate {
    public func replace() async throws(WorkOS.Failure) -> WorkOS.UserOrganizationMembership { try await self.contract.userManagement.organizationMemberships.reactivate.replace(id: self.id) }
}
