public import Coder
public import Email
public import WorkOS_Contracts_3
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.UserManagement.Waitlist {
    public struct Entries: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.UserManagement.Waitlist {
    public var entries: WorkOS.Path.UserManagement.Waitlist.Entries { .init(contract: contract, id: id) }
}

extension WorkOS.Path.UserManagement.Waitlist.Entries {
    public func list(
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts3.UserManagement.Waitlists.Entries.Request.ListQuery.Order? = nil,
        state: WorkOSContracts3.UserManagement.Waitlists.Entries.Request.ListQuery.State? = nil,
        email: String? = nil
    ) async throws(WorkOS.Failure) -> WorkOSContracts3.UserManagement.Waitlists.Entries.Reply.List {
        try await self.contract.userManagement.waitlists.entries.list(
            id: self.id,
            WorkOSContracts3.UserManagement.Waitlists.Entries.Request.ListQuery(before: before, after: after, limit: limit, order: order, state: state, email: email)
        )
    }

    public func create(
        email: Coder::Coder.Text<Email::Email.Address>,
        additionalFields: [String: String]? = nil,
        sendConfirmationEmail: Bool? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.WaitlistEntry {
        try await self.contract.userManagement.waitlists.entries.create(
            id: self.id,
            WorkOSContracts3.UserManagement.Waitlists.Entries.Request.Create(email: email, additionalFields: additionalFields, sendConfirmationEmail: sendConfirmationEmail)
        )
    }
}
