public import WorkOS_Contracts_3
public import WorkOS_Types

extension WorkOS.Path.UserManagement.User {
    public struct Identities: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.UserManagement.User {
    public var identities: WorkOS.Path.UserManagement.User.Identities { .init(contract: contract, id: id) }
}

extension WorkOS.Path.UserManagement.User.Identities {
    public func list() async throws(WorkOS.Failure) -> [WorkOSContracts3.UserManagement.Users.Identities.Reply.List] { try await self.contract.userManagement.users.identities.list(id: self.id) }
}
