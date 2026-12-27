public import Coder
public import Email
public import WorkOS_Contracts_3
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.UserManagement {
    public struct Invitations: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.UserManagement {
    public var invitations: WorkOS.Path.UserManagement.Invitations { .init(contract: contract) }
}

extension WorkOS.Path.UserManagement.Invitations {
    public func list(
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts3.UserManagement.Invitations.Request.ListQuery.Order? = nil,
        organizationId: String? = nil,
        email: Coder::Coder.Text<Email::Email.Address>? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.UserInviteList {
        try await self.contract.userManagement.invitations.list(
            WorkOSContracts3.UserManagement.Invitations.Request.ListQuery(before: before, after: after, limit: limit, order: order, organizationId: organizationId, email: email)
        )
    }

    public func create(
        email: Coder::Coder.Text<Email::Email.Address>,
        organizationId: String? = nil,
        roleSlug: String? = nil,
        expiresInDays: Int64? = nil,
        inviterUserId: String? = nil,
        locale: WorkOSContracts3.UserManagement.Invitations.Request.Create.Locale? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.UserInvite {
        try await self.contract.userManagement.invitations.create(
            WorkOSContracts3.UserManagement.Invitations.Request.Create(
                email: email,
                organizationId: organizationId,
                roleSlug: roleSlug,
                expiresInDays: expiresInDays,
                inviterUserId: inviterUserId,
                locale: locale
            )
        )
    }
}
