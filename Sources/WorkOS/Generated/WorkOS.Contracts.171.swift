public import WorkOS_Contracts_3
public import WorkOS_Types

extension WorkOS.Path.UserManagement {
    public struct WaitlistEntry: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.UserManagement {
    public func waitlistEntry(_ id: String) -> WorkOS.Path.UserManagement.WaitlistEntry { .init(contract: contract, id: id) }
}

extension WorkOS.Path.UserManagement.WaitlistEntry {
    public func delete() async throws(WorkOS.Failure) { try await self.contract.userManagement.waitlistEntries.delete(id: self.id) }

    public func approve() async throws(WorkOS.Failure) -> WorkOSContracts3.UserManagement.WaitlistEntries.Reply.Approve { try await self.contract.userManagement.waitlistEntries.approve(id: self.id) }

    public func deny() async throws(WorkOS.Failure) -> WorkOSContracts3.UserManagement.WaitlistEntries.Reply.Deny { try await self.contract.userManagement.waitlistEntries.deny(id: self.id) }
}
