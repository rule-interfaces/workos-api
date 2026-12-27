public import Coder
public import Email
public import WorkOS_Contracts_2
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Portal {
    public struct GenerateLink: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.Portal {
    public var generateLink: WorkOS.Path.Portal.GenerateLink { .init(contract: contract) }
}

extension WorkOS.Path.Portal.GenerateLink {
    public func create(
        organization: String,
        returnUrl: String? = nil,
        successUrl: String? = nil,
        externalUserId: String? = nil,
        intent: WorkOSContracts2.Portal.GenerateLink.Request.Create.Intent? = nil,
        itContactEmails: [Coder::Coder.Text<Email::Email.Address>]? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.PortalLinkResponse {
        try await self.contract.portal.generateLink.create(
            WorkOSContracts2.Portal.GenerateLink.Request.Create(
                organization: organization,
                returnUrl: returnUrl,
                successUrl: successUrl,
                externalUserId: externalUserId,
                intent: intent,
                itContactEmails: itContactEmails
            )
        )
    }
}
