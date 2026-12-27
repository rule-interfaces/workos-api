import WorkOS_Contracts_3
public import WorkOS_Types

extension WorkOS.Path.UserManagement.User {
    public struct Application: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
        package let applicationId: String
    }
}

extension WorkOS.Path.UserManagement.User {
    public func application(_ applicationId: String) -> WorkOS.Path.UserManagement.User.Application { .init(contract: contract, id: id, applicationId: applicationId) }
}

extension WorkOS.Path.UserManagement.User.Application {
    public func delete() async throws(WorkOS.Failure) { try await self.contract.userManagement.users.authorizedApplications.delete(id: self.id, applicationId: self.applicationId) }
}
