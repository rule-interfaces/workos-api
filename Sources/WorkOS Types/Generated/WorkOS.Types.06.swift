public import JSON
public import JSON_Macros
public import WorkOS_Types_1

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SsoTokenResponse: Hashable, Sendable, JSON.Coded {
        public let tokenType: WorkOS.SsoTokenResponse.TokenType
        public var accessToken: String
        public var expiresIn: Int64
        public var profile: WorkOS.Profile
        public var oauthTokens: WorkOS.SsoTokenResponse.OauthTokens?

        public init(accessToken: String, expiresIn: Int64, profile: WorkOS.Profile, oauthTokens: WorkOS.SsoTokenResponse.OauthTokens? = nil) {
            self.accessToken = accessToken
            self.expiresIn = expiresIn
            self.profile = profile
            self.oauthTokens = oauthTokens
            self.tokenType = .bearer
        }

        private init(tokenType: WorkOS.SsoTokenResponse.TokenType, accessToken: String, expiresIn: Int64, profile: WorkOS.Profile, oauthTokens: WorkOS.SsoTokenResponse.OauthTokens?) {
            self.tokenType = tokenType
            self.accessToken = accessToken
            self.expiresIn = expiresIn
            self.profile = profile
            self.oauthTokens = oauthTokens
        }
    }
}

extension WorkOS.SsoTokenResponse.TokenType {
    public var description: String { rawValue }
}

extension WorkOS.SsoTokenResponse {
    public enum TokenType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bearer = "Bearer"
    }
}

extension WorkOS.SsoTokenResponse {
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
