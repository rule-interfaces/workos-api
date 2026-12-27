public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupList: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.GroupList.Object
        public var data: [WorkOS.Group]
        public var listMetadata: WorkOS.GroupList.ListMetadata

        public init(data: [WorkOS.Group], listMetadata: WorkOS.GroupList.ListMetadata) {
            self.data = data
            self.listMetadata = listMetadata
            self.object = .list
        }

        private init(object: WorkOS.GroupList.Object, data: [WorkOS.Group], listMetadata: WorkOS.GroupList.ListMetadata) {
            self.object = object
            self.data = data
            self.listMetadata = listMetadata
        }
    }
}

extension WorkOS.GroupList.Object {
    public var description: String { rawValue }
}

extension WorkOS.GroupList {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension WorkOS.GroupList {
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
