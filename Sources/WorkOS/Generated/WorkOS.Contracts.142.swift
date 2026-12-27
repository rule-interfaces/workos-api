public import WorkOS_Contracts_3
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.UserManagement {
    public struct Invitation: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.UserManagement {
    public func invitation(_ id: String) -> WorkOS.Path.UserManagement.Invitation { .init(contract: contract, id: id) }
}

extension WorkOS.Path.UserManagement.Invitation {
    public func get() async throws(WorkOS.Failure) -> WorkOS.UserInvite { try await self.contract.userManagement.invitations.get(id: self.id) }

    public func accept() async throws(WorkOS.Failure) -> WorkOSContracts3.UserManagement.Invitations.Reply.Accept { try await self.contract.userManagement.invitations.accept(id: self.id) }

    public func resend(locale: WorkOSContracts3.UserManagement.Invitations.Request.Resend.Locale? = nil) async throws(WorkOS.Failure) -> WorkOS.UserInvite {
        try await self.contract.userManagement.invitations.resend(id: self.id, WorkOSContracts3.UserManagement.Invitations.Request.Resend(locale: locale))
    }

    public func revoke() async throws(WorkOS.Failure) -> WorkOSContracts3.UserManagement.Invitations.Reply.Revoke { try await self.contract.userManagement.invitations.revoke(id: self.id) }
}
