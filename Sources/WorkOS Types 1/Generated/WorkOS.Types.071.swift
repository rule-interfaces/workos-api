public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DirectoryGroupList: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.DirectoryGroupList.Object
        public var data: [WorkOS.DirectoryGroup]
        public var listMetadata: WorkOS.DirectoryGroupList.ListMetadata

        public init(data: [WorkOS.DirectoryGroup], listMetadata: WorkOS.DirectoryGroupList.ListMetadata) {
            self.data = data
            self.listMetadata = listMetadata
            self.object = .list
        }

        private init(object: WorkOS.DirectoryGroupList.Object, data: [WorkOS.DirectoryGroup], listMetadata: WorkOS.DirectoryGroupList.ListMetadata) {
            self.object = object
            self.data = data
            self.listMetadata = listMetadata
        }
    }
}

extension WorkOS.DirectoryGroupList.Object {
    public var description: String { rawValue }
}

extension WorkOS.DirectoryGroupList {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension WorkOS.DirectoryGroupList {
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
