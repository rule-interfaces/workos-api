public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiKeyValidationResponse: Hashable, Sendable, JSON.Coded {
        public var apiKey: WorkOS.ApiKey?
        public var agentRegistrationId: String?

        public init(apiKey: WorkOS.ApiKey? = nil, agentRegistrationId: String? = nil) {
            self.apiKey = apiKey
            self.agentRegistrationId = agentRegistrationId
        }
    }
}
