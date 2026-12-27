public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuditLogEventContext: Hashable, Sendable, JSON.Coded {
        public var location: String
        public var userAgent: String?

        public init(location: String, userAgent: String? = nil) {
            self.location = location
            self.userAgent = userAgent
        }
    }
}
