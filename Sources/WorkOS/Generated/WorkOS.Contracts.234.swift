public import WorkOS_Contracts_2
public import WorkOS_Types

extension WorkOS.Path.Organization {
    public struct Contact: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
        package let contactId: String
    }
}

extension WorkOS.Path.Organization {
    public func contact(_ contactId: String) -> WorkOS.Path.Organization.Contact { .init(contract: contract, id: id, contactId: contactId) }
}

extension WorkOS.Path.Organization.Contact {
    public func delete() async throws(WorkOS.Failure) { try await self.contract.organizations.itContacts.delete(id: self.id, contactId: self.contactId) }

    public func invite(intents: [WorkOSContracts2.Organizations.ItContacts.Request.Invite.Intents]) async throws(WorkOS.Failure) {
        try await self.contract.organizations.itContacts.invite(id: self.id, contactId: self.contactId, WorkOSContracts2.Organizations.ItContacts.Request.Invite(intents: intents))
    }

    public func revoke() async throws(WorkOS.Failure) { try await self.contract.organizations.itContacts.revoke(id: self.id, contactId: self.contactId) }
}
