public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DirectoryUserList: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.DirectoryUserList.Object
        public var data: [WorkOS.DirectoryUserWithGroups]
        public var listMetadata: WorkOS.DirectoryUserList.ListMetadata

        public init(data: [WorkOS.DirectoryUserWithGroups], listMetadata: WorkOS.DirectoryUserList.ListMetadata) {
            self.data = data
            self.listMetadata = listMetadata
            self.object = .list
        }

        private init(object: WorkOS.DirectoryUserList.Object, data: [WorkOS.DirectoryUserWithGroups], listMetadata: WorkOS.DirectoryUserList.ListMetadata) {
            self.object = object
            self.data = data
            self.listMetadata = listMetadata
        }
    }
}

extension WorkOS.DirectoryUserList.Object {
    public var description: String { rawValue }
}

extension WorkOS.DirectoryUserList {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension WorkOS.DirectoryUserList {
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
