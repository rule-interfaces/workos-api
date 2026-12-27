public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarDetectionDomainSignUps: Hashable, Sendable, JSON.Coded {
        public var rootDomain: String
        public var count: Int64?

        public init(rootDomain: String, count: Int64? = nil) {
            self.rootDomain = rootDomain
            self.count = count
        }
    }
}
