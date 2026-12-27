public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiKeyInstallation: Hashable, Sendable, JSON.Coded {
        public var secret: String
        public var userId: String
        public var organizationId: String?

        public init(secret: String, userId: String, organizationId: String? = nil) {
            self.secret = secret
            self.userId = userId
            self.organizationId = organizationId
        }
    }
}
