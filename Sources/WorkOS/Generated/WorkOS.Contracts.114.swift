public import Coder
public import Form
import Form_IETF_RFC_3986
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3986
public import WorkOS_Contracts_3
public import WorkOS_Types

extension WorkOS.Path.UserManagement {
    public struct Authorize: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.UserManagement {
    public var authorize: WorkOS.Path.UserManagement.Authorize { .init(contract: contract) }
}

extension WorkOS.Path.UserManagement.Authorize {
    public func get(
        redirectUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        clientId: String,
        codeChallengeMethod: String? = nil,
        codeChallenge: String? = nil,
        domainHint: String? = nil,
        connectionId: String? = nil,
        providerQueryParams: [String: String]? = nil,
        providerScopes: WorkOS.Joined<String>? = nil,
        invitationToken: String? = nil,
        maxAge: Int64? = nil,
        screenHint: WorkOSContracts3.UserManagement.Authorize.Request.GetQuery.ScreenHint? = nil,
        loginHint: String? = nil,
        provider: WorkOSContracts3.UserManagement.Authorize.Request.GetQuery.Provider? = nil,
        prompt: String? = nil,
        state: String? = nil,
        organizationId: String? = nil
    ) async throws(WorkOS.Failure) {
        _ = try await self.contract.userManagement.authorize.get(
            WorkOSContracts3.UserManagement.Authorize.Request.GetQuery(
                redirectUri: redirectUri,
                clientId: clientId,
                codeChallengeMethod: codeChallengeMethod,
                codeChallenge: codeChallenge,
                domainHint: domainHint,
                connectionId: connectionId,
                providerQueryParams: providerQueryParams,
                providerScopes: providerScopes,
                invitationToken: invitationToken,
                maxAge: maxAge,
                screenHint: screenHint,
                loginHint: loginHint,
                provider: provider,
                prompt: prompt,
                state: state,
                organizationId: organizationId
            )
        )
    }

    public func getReply(
        redirectUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        clientId: String,
        codeChallengeMethod: String? = nil,
        codeChallenge: String? = nil,
        domainHint: String? = nil,
        connectionId: String? = nil,
        providerQueryParams: [String: String]? = nil,
        providerScopes: WorkOS.Joined<String>? = nil,
        invitationToken: String? = nil,
        maxAge: Int64? = nil,
        screenHint: WorkOSContracts3.UserManagement.Authorize.Request.GetQuery.ScreenHint? = nil,
        loginHint: String? = nil,
        provider: WorkOSContracts3.UserManagement.Authorize.Request.GetQuery.Provider? = nil,
        prompt: String? = nil,
        state: String? = nil,
        organizationId: String? = nil
    ) async throws(WorkOS.Failure) -> HTTP.Reply.Message<WorkOSContracts3.UserManagement.Authorize.Reply.GetHeaders, HTTP.Reply.Nothing> {
        try await self.contract.userManagement.authorize.get(
            WorkOSContracts3.UserManagement.Authorize.Request.GetQuery(
                redirectUri: redirectUri,
                clientId: clientId,
                codeChallengeMethod: codeChallengeMethod,
                codeChallenge: codeChallenge,
                domainHint: domainHint,
                connectionId: connectionId,
                providerQueryParams: providerQueryParams,
                providerScopes: providerScopes,
                invitationToken: invitationToken,
                maxAge: maxAge,
                screenHint: screenHint,
                loginHint: loginHint,
                provider: provider,
                prompt: prompt,
                state: state,
                organizationId: organizationId
            )
        )
    }
}
