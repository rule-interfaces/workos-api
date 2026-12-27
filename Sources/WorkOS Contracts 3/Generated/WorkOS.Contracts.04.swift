public import Coder
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
public import IETF_RFC_3986
public import IETF_RFC_9110
public import Interface
public import WorkOS_Types

extension WorkOSContracts3.UserManagement {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authorize: Authorize.Interface, Sendable {
        public protocol Interface {
            var device: WorkOSContracts3.UserManagement.Authorize.Device { get }
            func get(
                _ query: WorkOSContracts3.UserManagement.Authorize.Request.GetQuery
            ) async throws(WorkOS.Failure) -> HTTP.Reply.Message<WorkOSContracts3.UserManagement.Authorize.Reply.GetHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension WorkOSContracts3.UserManagement.Authorize: HTTP.Interface {}

extension WorkOSContracts3.UserManagement.Authorize.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "user_management/authorize"
        HTTP.Query.Pair("response_type", "code")
        HTTP.Query.form(WorkOSContracts3.UserManagement.Authorize.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, WorkOSContracts3.UserManagement.Authorize.Reply.GetHeaders>, HTTP.Reply.Nothing>, WorkOS.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(WorkOSContracts3.UserManagement.Authorize.Reply.GetHeaders.self), HTTP.Reply.Nothing()), or: WorkOS.Failure.refusal)
    }
}

extension WorkOSContracts3.UserManagement.Authorize {
    public enum Request {}
}

extension WorkOSContracts3.UserManagement.Authorize.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var redirectUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var clientId: String
        public var codeChallengeMethod: String?
        public var codeChallenge: String?
        public var domainHint: String?
        public var connectionId: String?
        public var providerQueryParams: [String: String]?
        public var providerScopes: WorkOS.Joined<String>?
        public var invitationToken: String?
        public var maxAge: Int64?
        public var screenHint: WorkOSContracts3.UserManagement.Authorize.Request.GetQuery.ScreenHint?
        public var loginHint: String?
        public var provider: WorkOSContracts3.UserManagement.Authorize.Request.GetQuery.Provider?
        public var prompt: String?
        public var state: String?
        public var organizationId: String?

        public init(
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
        ) {
            self.redirectUri = redirectUri
            self.clientId = clientId
            self.codeChallengeMethod = codeChallengeMethod
            self.codeChallenge = codeChallenge
            self.domainHint = domainHint
            self.connectionId = connectionId
            self.providerQueryParams = providerQueryParams
            self.providerScopes = providerScopes
            self.invitationToken = invitationToken
            self.maxAge = maxAge
            self.screenHint = screenHint
            self.loginHint = loginHint
            self.provider = provider
            self.prompt = prompt
            self.state = state
            self.organizationId = organizationId
        }
    }
}

extension WorkOSContracts3.UserManagement.Authorize {
    public enum Reply {}
}

extension WorkOSContracts3.UserManagement.Authorize.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(location: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.location = location
        }
    }
}

extension WorkOSContracts3.UserManagement.Authorize.Request.GetQuery.ScreenHint {
    public var description: String { rawValue }
}

extension WorkOSContracts3.UserManagement.Authorize.Request.GetQuery.Provider {
    public var description: String { rawValue }
}

extension WorkOSContracts3.UserManagement.Authorize.Request.GetQuery {
    public enum ScreenHint: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case signUp = "sign-up"
        case signIn = "sign-in"
    }
}

extension WorkOSContracts3.UserManagement.Authorize.Request.GetQuery {
    public enum Provider: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case authkit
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

extension WorkOSContracts3.UserManagement.Authorize.Reply.GetHeaders {
    public static var names: [String] { ["location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension WorkOSContracts3.UserManagement.Authorize.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var location: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(location: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.location = location
        }
    }
}
