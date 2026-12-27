public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProtectedResourceList: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.ProtectedResourceList.Object
        public var data: [WorkOS.ProtectedResource]
        public var listMetadata: WorkOS.ProtectedResourceList.ListMetadata

        public init(data: [WorkOS.ProtectedResource], listMetadata: WorkOS.ProtectedResourceList.ListMetadata) {
            self.data = data
            self.listMetadata = listMetadata
            self.object = .list
        }

        private init(object: WorkOS.ProtectedResourceList.Object, data: [WorkOS.ProtectedResource], listMetadata: WorkOS.ProtectedResourceList.ListMetadata) {
            self.object = object
            self.data = data
            self.listMetadata = listMetadata
        }
    }
}

extension WorkOS.ProtectedResourceList.Object {
    public var description: String { rawValue }
}

extension WorkOS.ProtectedResourceList {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension WorkOS.ProtectedResourceList {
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
