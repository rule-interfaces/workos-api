import WorkOS_Contracts_1
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Authkit.Oauth2 {
    public struct Complete: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.Authkit.Oauth2 {
    public var complete: WorkOS.Path.Authkit.Oauth2.Complete { .init(contract: contract) }
}

extension WorkOS.Path.Authkit.Oauth2.Complete {
    public func create(
        externalAuthId: String,
        user: WorkOS.UserObject,
        userConsentOptions: [WorkOS.UserConsentOption]? = nil,
        organizationId: String? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.ExternalAuthCompleteResponse {
        try await self.contract.authkit.oauth2.complete.create(
            WorkOSContracts1.Authkit.Oauth2.Complete.Request.Create(externalAuthId: externalAuthId, user: user, userConsentOptions: userConsentOptions, organizationId: organizationId)
        )
    }
}
