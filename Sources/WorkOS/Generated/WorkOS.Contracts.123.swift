public import Coder
public import Email
public import WorkOS_Contracts_3
public import WorkOS_Types

extension WorkOS.Path.UserManagement {
    public struct MagicAuth: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.UserManagement {
    public var magicAuth: WorkOS.Path.UserManagement.MagicAuth { .init(contract: contract) }
}

extension WorkOS.Path.UserManagement.MagicAuth {
    public func create(
        email: Coder::Coder.Text<Email::Email.Address>,
        invitationToken: String? = nil,
        ipAddress: String? = nil,
        userAgent: String? = nil,
        radarAuthAttemptId: String? = nil,
        signalsId: String? = nil,
        locale: WorkOSContracts3.UserManagement.MagicAuth.Request.Create.Locale? = nil
    ) async throws(WorkOS.Failure) -> WorkOSContracts3.UserManagement.MagicAuth.Reply.Create {
        try await self.contract.userManagement.magicAuth.create(
            WorkOSContracts3.UserManagement.MagicAuth.Request.Create(
                email: email,
                invitationToken: invitationToken,
                ipAddress: ipAddress,
                userAgent: userAgent,
                radarAuthAttemptId: radarAuthAttemptId,
                signalsId: signalsId,
                locale: locale
            )
        )
    }
}
