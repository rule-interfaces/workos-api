import WorkOS_Contracts_3
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.UserManagement.Users {
    public struct ExternalIdStep: Sendable {
        package let contract: WorkOSContracts.API
        package let externalId: String
    }
}

extension WorkOS.Path.UserManagement.Users {
    public func externalId(_ externalId: String) -> WorkOS.Path.UserManagement.Users.ExternalIdStep { .init(contract: contract, externalId: externalId) }
}

extension WorkOS.Path.UserManagement.Users.ExternalIdStep {
    public func get() async throws(WorkOS.Failure) -> WorkOS.User { try await self.contract.userManagement.users.externalId.get(externalId: self.externalId) }
}
