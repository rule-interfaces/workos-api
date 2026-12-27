public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DirectoryList: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.DirectoryList.Object
        public var data: [WorkOS.Directory]
        public var listMetadata: WorkOS.DirectoryList.ListMetadata

        public init(data: [WorkOS.Directory], listMetadata: WorkOS.DirectoryList.ListMetadata) {
            self.data = data
            self.listMetadata = listMetadata
            self.object = .list
        }

        private init(object: WorkOS.DirectoryList.Object, data: [WorkOS.Directory], listMetadata: WorkOS.DirectoryList.ListMetadata) {
            self.object = object
            self.data = data
            self.listMetadata = listMetadata
        }
    }
}

extension WorkOS.DirectoryList.Object {
    public var description: String { rawValue }
}

extension WorkOS.DirectoryList {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension WorkOS.DirectoryList {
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
