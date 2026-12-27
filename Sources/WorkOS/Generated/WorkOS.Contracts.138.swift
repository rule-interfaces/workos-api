public import WorkOS_Contracts_3
public import WorkOS_Types

extension WorkOS.Path.UserManagement {
    public struct Waitlists: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.UserManagement {
    public var waitlists: WorkOS.Path.UserManagement.Waitlists { .init(contract: contract) }
}

extension WorkOS.Path.UserManagement.Waitlists {
    public func list() async throws(WorkOS.Failure) -> WorkOSContracts3.UserManagement.Waitlists.Reply.List { try await self.contract.userManagement.waitlists.list() }
}
