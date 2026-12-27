public import Coder
public import Form
import Form_IETF_RFC_3986
public import IETF_RFC_3986
public import WorkOS_Contracts_2
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Sso {
    public struct Authorize: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.Sso {
    public var authorize: WorkOS.Path.Sso.Authorize { .init(contract: contract) }
}

extension WorkOS.Path.Sso.Authorize {
    public func get(
        clientId: String,
        redirectUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
        providerScopes: WorkOS.Joined<String>? = nil,
        providerQueryParams: [String: String]? = nil,
        domain: String? = nil,
        provider: WorkOSContracts2.Sso.Authorize.Request.GetQuery.Provider? = nil,
        state: String? = nil,
        connection: String? = nil,
        organization: String? = nil,
        domainHint: String? = nil,
        loginHint: String? = nil,
        nonce: String? = nil,
        prompt: String? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.SsoAuthorizeUrlResponse {
        try await self.contract.sso.authorize.get(
            WorkOSContracts2.Sso.Authorize.Request.GetQuery(
                clientId: clientId,
                redirectUri: redirectUri,
                providerScopes: providerScopes,
                providerQueryParams: providerQueryParams,
                domain: domain,
                provider: provider,
                state: state,
                connection: connection,
                organization: organization,
                domainHint: domainHint,
                loginHint: loginHint,
                nonce: nonce,
                prompt: prompt
            )
        )
    }
}
