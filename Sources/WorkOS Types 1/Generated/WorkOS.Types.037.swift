public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectApplicationList: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.ConnectApplicationList.Object
        public var data: [WorkOS.ConnectApplication]
        public var listMetadata: WorkOS.ConnectApplicationList.ListMetadata

        public init(data: [WorkOS.ConnectApplication], listMetadata: WorkOS.ConnectApplicationList.ListMetadata) {
            self.data = data
            self.listMetadata = listMetadata
            self.object = .list
        }

        private init(object: WorkOS.ConnectApplicationList.Object, data: [WorkOS.ConnectApplication], listMetadata: WorkOS.ConnectApplicationList.ListMetadata) {
            self.object = object
            self.data = data
            self.listMetadata = listMetadata
        }
    }
}

extension WorkOS.ConnectApplicationList.Object {
    public var description: String { rawValue }
}

extension WorkOS.ConnectApplicationList {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension WorkOS.ConnectApplicationList {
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
