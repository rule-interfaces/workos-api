public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedirectUriInput: Hashable, Sendable, JSON.Coded {
        public var uri: String
        public var `default`: Bool?

        public init(uri: String, default: Bool? = nil) {
            self.uri = uri
            self.`default` = `default`
        }
    }
}
