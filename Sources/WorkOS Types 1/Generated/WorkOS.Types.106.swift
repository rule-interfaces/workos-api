public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SsoLogoutAuthorizeResponse: Hashable, Sendable, JSON.Coded {
        public var logoutUrl: String
        public var logoutToken: String

        public init(logoutUrl: String, logoutToken: String) {
            self.logoutUrl = logoutUrl
            self.logoutToken = logoutToken
        }
    }
}
