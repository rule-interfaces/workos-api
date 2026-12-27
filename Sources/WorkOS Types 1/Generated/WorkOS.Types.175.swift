public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarDetectionDomainProtectionsDetails: Hashable, Sendable, JSON.Coded {
        public var listId: String
        public var list: WorkOS.RadarDetectionList?
        public var alsoMatchedListIds: [String]?
        public var alsoMatchedLists: [WorkOS.RadarDetectionList?]?
        public var matchedDomain: String?

        public init(listId: String, list: WorkOS.RadarDetectionList? = nil, alsoMatchedListIds: [String]? = nil, alsoMatchedLists: [WorkOS.RadarDetectionList?]? = nil, matchedDomain: String? = nil) {
            self.listId = listId
            self.list = list
            self.alsoMatchedListIds = alsoMatchedListIds
            self.alsoMatchedLists = alsoMatchedLists
            self.matchedDomain = matchedDomain
        }
    }
}
