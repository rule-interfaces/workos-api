public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserList: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.UserList.Object
        public var data: [WorkOS.User]
        public var listMetadata: WorkOS.UserList.ListMetadata

        public init(data: [WorkOS.User], listMetadata: WorkOS.UserList.ListMetadata) {
            self.data = data
            self.listMetadata = listMetadata
            self.object = .list
        }

        private init(object: WorkOS.UserList.Object, data: [WorkOS.User], listMetadata: WorkOS.UserList.ListMetadata) {
            self.object = object
            self.data = data
            self.listMetadata = listMetadata
        }
    }
}

extension WorkOS.UserList.Object {
    public var description: String { rawValue }
}

extension WorkOS.UserList {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension WorkOS.UserList {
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
