public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake)
    public struct AuditLogsRetention: Hashable, Sendable, JSON.Coded {
        public var retentionPeriodInDays: Int64?

        public init(retentionPeriodInDays: Int64? = nil) {
            self.retentionPeriodInDays = retentionPeriodInDays
        }
    }
}
