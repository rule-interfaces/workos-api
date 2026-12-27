import WorkOS_Contracts_3
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.UserManagement {
    public struct Waitlist: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.UserManagement {
    public func waitlist(_ id: String) -> WorkOS.Path.UserManagement.Waitlist { .init(contract: contract, id: id) }
}

extension WorkOS.Path.UserManagement.Waitlist {
    public func get() async throws(WorkOS.Failure) -> WorkOS.Waitlist { try await self.contract.userManagement.waitlists.get(id: self.id) }
}
