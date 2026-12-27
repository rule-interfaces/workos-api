public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuditLogEventCreateResponse: Hashable, Sendable, JSON.Coded {
        public var success: Bool

        public init(success: Bool) {
            self.success = success
        }
    }
}
