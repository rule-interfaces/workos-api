public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarDetectionIpSignUps: Hashable, Sendable, JSON.Coded {
        public var count: Int64
        public var windowMinutes: Int64

        public init(count: Int64, windowMinutes: Int64) {
            self.count = count
            self.windowMinutes = windowMinutes
        }
    }
}
