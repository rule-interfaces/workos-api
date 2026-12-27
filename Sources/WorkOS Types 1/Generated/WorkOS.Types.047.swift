public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionList: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.ConnectionList.Object
        public var data: [WorkOS.Connection]
        public var listMetadata: WorkOS.ConnectionList.ListMetadata

        public init(data: [WorkOS.Connection], listMetadata: WorkOS.ConnectionList.ListMetadata) {
            self.data = data
            self.listMetadata = listMetadata
            self.object = .list
        }

        private init(object: WorkOS.ConnectionList.Object, data: [WorkOS.Connection], listMetadata: WorkOS.ConnectionList.ListMetadata) {
            self.object = object
            self.data = data
            self.listMetadata = listMetadata
        }
    }
}

extension WorkOS.ConnectionList.Object {
    public var description: String { rawValue }
}

extension WorkOS.ConnectionList {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension WorkOS.ConnectionList {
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
