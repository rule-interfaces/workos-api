public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItContactList: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.ItContactList.Object
        public var data: [WorkOS.ItContact]
        public var listMetadata: WorkOS.ItContactList.ListMetadata

        public init(data: [WorkOS.ItContact], listMetadata: WorkOS.ItContactList.ListMetadata) {
            self.data = data
            self.listMetadata = listMetadata
            self.object = .list
        }

        private init(object: WorkOS.ItContactList.Object, data: [WorkOS.ItContact], listMetadata: WorkOS.ItContactList.ListMetadata) {
            self.object = object
            self.data = data
            self.listMetadata = listMetadata
        }
    }
}

extension WorkOS.ItContactList.Object {
    public var description: String { rawValue }
}

extension WorkOS.ItContactList {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension WorkOS.ItContactList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListMetadata: Hashable, Sendable, JSON.Coded {
        public var before: String?
        public var after: String?

        public init(before: String? = nil, after: String? = nil) {
            self.before = before
            self.after = after
        }
    }
}
