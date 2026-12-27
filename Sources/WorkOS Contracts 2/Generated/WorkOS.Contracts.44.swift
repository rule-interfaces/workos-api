public import Coder
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3986
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3986
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts2.Sso {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authorize: Authorize.Interface, Sendable {
        public protocol Interface {
            func get(_ query: WorkOSContracts2.Sso.Authorize.Request.GetQuery) async throws(WorkOS.Failure) -> WorkOS.SsoAuthorizeUrlResponse
        }
    }
}

extension WorkOSContracts2.Sso.Authorize: HTTP.Interface {}

extension WorkOSContracts2.Sso.Authorize.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "sso/authorize"
        HTTP.Query.Pair("response_type", "code")
        HTTP.Query.form(WorkOSContracts2.Sso.Authorize.Request.GetQuery.self)
    }
}

extension WorkOSContracts2.Sso.Authorize {
    public enum Request {}
}

extension WorkOSContracts2.Sso.Authorize.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var clientId: String
        public var redirectUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var providerScopes: WorkOS.Joined<String>?
        public var providerQueryParams: [String: String]?
        public var domain: String?
        public var provider: WorkOSContracts2.Sso.Authorize.Request.GetQuery.Provider?
        public var state: String?
        public var connection: String?
        public var organization: String?
        public var domainHint: String?
        public var loginHint: String?
        public var nonce: String?
        public var prompt: String?

        public init(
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
        ) {
            self.clientId = clientId
            self.redirectUri = redirectUri
            self.providerScopes = providerScopes
            self.providerQueryParams = providerQueryParams
            self.domain = domain
            self.provider = provider
            self.state = state
            self.connection = connection
            self.organization = organization
            self.domainHint = domainHint
            self.loginHint = loginHint
            self.nonce = nonce
            self.prompt = prompt
        }
    }
}

extension WorkOSContracts2.Sso.Authorize.Request.GetQuery.Provider {
    public var description: String { rawValue }
}

extension WorkOSContracts2.Sso.Authorize.Request.GetQuery {
    public enum Provider: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case appleOAuth = "AppleOAuth"
        case bitbucketOAuth = "BitbucketOAuth"
        case gitHubOAuth = "GitHubOAuth"
        case gitLabOAuth = "GitLabOAuth"
        case googleOAuth = "GoogleOAuth"
        case intuitOAuth = "IntuitOAuth"
        case linkedInOAuth = "LinkedInOAuth"
        case microsoftOAuth = "MicrosoftOAuth"
        case salesforceOAuth = "SalesforceOAuth"
        case slackOAuth = "SlackOAuth"
        case vercelMarketplaceOAuth = "VercelMarketplaceOAuth"
        case vercelOAuth = "VercelOAuth"
        case xeroOAuth = "XeroOAuth"
    }
}
