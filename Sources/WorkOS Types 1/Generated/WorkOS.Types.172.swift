public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarDetectionAllowedBy: Hashable, Sendable, JSON.Coded {
        public var listId: String
        public var list: WorkOS.RadarDetectionList?
        public var entry: String?

        public init(listId: String, list: WorkOS.RadarDetectionList? = nil, entry: String? = nil) {
            self.listId = listId
            self.list = list
            self.entry = entry
        }
    }
}
