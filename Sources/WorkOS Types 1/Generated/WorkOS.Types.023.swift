public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExternalAuthCompleteResponse: Hashable, Sendable, JSON.Coded {
        public var redirectUri: String

        public init(redirectUri: String) {
            self.redirectUri = redirectUri
        }
    }
}
