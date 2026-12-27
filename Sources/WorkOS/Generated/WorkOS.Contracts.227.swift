public import Coder
public import Email
import WorkOS_Contracts_2
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Organization {
    public struct ItContacts: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.Organization {
    public var itContacts: WorkOS.Path.Organization.ItContacts { .init(contract: contract, id: id) }
}

extension WorkOS.Path.Organization.ItContacts {
    public func list() async throws(WorkOS.Failure) -> WorkOS.ItContactList { try await self.contract.organizations.itContacts.list(id: self.id) }

    public func create(email: Coder::Coder.Text<Email::Email.Address>) async throws(WorkOS.Failure) -> WorkOS.ItContact {
        try await self.contract.organizations.itContacts.create(id: self.id, WorkOSContracts2.Organizations.ItContacts.Request.Create(email: email))
    }
}
