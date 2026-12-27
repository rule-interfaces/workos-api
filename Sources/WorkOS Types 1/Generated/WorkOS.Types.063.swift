public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataIntegrationAuthorizeUrlResponse: Hashable, Sendable, JSON.Coded {
        public var url: String
        public var state: String
        public var completion: String?

        public init(url: String, state: String, completion: String? = nil) {
            self.url = url
            self.state = state
            self.completion = completion
        }
    }
}
