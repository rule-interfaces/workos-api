public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticateResponse: Hashable, Sendable, JSON.Coded {
        public var user: WorkOS.User
        public var accessToken: String
        public var refreshToken: String
        public var organizationId: String?
        public var authkitAuthorizationCode: String?
        public var authenticationMethod: WorkOS.AuthenticateResponse.AuthenticationMethod?
        public var impersonator: WorkOS.AuthenticateResponse.Impersonator?
        public var oauthTokens: WorkOS.AuthenticateResponse.OauthTokens?

        public init(
            user: WorkOS.User,
            accessToken: String,
            refreshToken: String,
            organizationId: String? = nil,
            authkitAuthorizationCode: String? = nil,
            authenticationMethod: WorkOS.AuthenticateResponse.AuthenticationMethod? = nil,
            impersonator: WorkOS.AuthenticateResponse.Impersonator? = nil,
            oauthTokens: WorkOS.AuthenticateResponse.OauthTokens? = nil
        ) {
            self.user = user
            self.accessToken = accessToken
            self.refreshToken = refreshToken
            self.organizationId = organizationId
            self.authkitAuthorizationCode = authkitAuthorizationCode
            self.authenticationMethod = authenticationMethod
            self.impersonator = impersonator
            self.oauthTokens = oauthTokens
        }
    }
}

extension WorkOS.AuthenticateResponse.AuthenticationMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SSO": .sso
            case "Password": .password
            case "Passkey": .passkey
            case "AppleOAuth": .appleOAuth
            case "BitbucketOAuth": .bitbucketOAuth
            case "CrossAppAuth": .crossAppAuth
            case "ExternalAuth": .externalAuth
            case "GitHubOAuth": .gitHubOAuth
            case "GitLabOAuth": .gitLabOAuth
            case "GoogleOAuth": .googleOAuth
            case "IntuitOAuth": .intuitOAuth
            case "LinkedInOAuth": .linkedInOAuth
            case "MicrosoftOAuth": .microsoftOAuth
            case "SalesforceOAuth": .salesforceOAuth
            case "SlackOAuth": .slackOAuth
            case "VercelMarketplaceOAuth": .vercelMarketplaceOAuth
            case "VercelOAuth": .vercelOAuth
            case "XeroOAuth": .xeroOAuth
            case "MagicAuth": .magicAuth
            case "Impersonation": .impersonation
            case "MigratedSession": .migratedSession
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sso: "SSO"
        case .password: "Password"
        case .passkey: "Passkey"
        case .appleOAuth: "AppleOAuth"
        case .bitbucketOAuth: "BitbucketOAuth"
        case .crossAppAuth: "CrossAppAuth"
        case .externalAuth: "ExternalAuth"
        case .gitHubOAuth: "GitHubOAuth"
        case .gitLabOAuth: "GitLabOAuth"
        case .googleOAuth: "GoogleOAuth"
        case .intuitOAuth: "IntuitOAuth"
        case .linkedInOAuth: "LinkedInOAuth"
        case .microsoftOAuth: "MicrosoftOAuth"
        case .salesforceOAuth: "SalesforceOAuth"
        case .slackOAuth: "SlackOAuth"
        case .vercelMarketplaceOAuth: "VercelMarketplaceOAuth"
        case .vercelOAuth: "VercelOAuth"
        case .xeroOAuth: "XeroOAuth"
        case .magicAuth: "MagicAuth"
        case .impersonation: "Impersonation"
        case .migratedSession: "MigratedSession"
        case .other(let value): value
        }
    }
}

extension WorkOS.AuthenticateResponse {
    public enum AuthenticationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sso
        case password
        case passkey
        case appleOAuth
        case bitbucketOAuth
        case crossAppAuth
        case externalAuth
        case gitHubOAuth
        case gitLabOAuth
        case googleOAuth
        case intuitOAuth
        case linkedInOAuth
        case microsoftOAuth
        case salesforceOAuth
        case slackOAuth
        case vercelMarketplaceOAuth
        case vercelOAuth
        case xeroOAuth
        case magicAuth
        case impersonation
        case migratedSession
        case other(String)
    }
}

extension WorkOS.AuthenticateResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Impersonator: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var reason: String?

        public init(email: String, reason: String? = nil) {
            self.email = email
            self.reason = reason
        }
    }
}

extension WorkOS.AuthenticateResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OauthTokens: Hashable, Sendable, JSON.Coded {
        public var provider: String
        public var refreshToken: String
        public var accessToken: String
        public var expiresAt: Int64
        public var scopes: [String]

        public init(provider: String, refreshToken: String, accessToken: String, expiresAt: Int64, scopes: [String]) {
            self.provider = provider
            self.refreshToken = refreshToken
            self.accessToken = accessToken
            self.expiresAt = expiresAt
            self.scopes = scopes
        }
    }
}
