public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProtectedResourcePermissionList: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.ProtectedResourcePermissionList.Object
        public var data: [WorkOS.ProtectedResourcePermission]
        public var listMetadata: WorkOS.ProtectedResourcePermissionList.ListMetadata

        public init(data: [WorkOS.ProtectedResourcePermission], listMetadata: WorkOS.ProtectedResourcePermissionList.ListMetadata) {
            self.data = data
            self.listMetadata = listMetadata
            self.object = .list
        }

        private init(object: WorkOS.ProtectedResourcePermissionList.Object, data: [WorkOS.ProtectedResourcePermission], listMetadata: WorkOS.ProtectedResourcePermissionList.ListMetadata) {
            self.object = object
            self.data = data
            self.listMetadata = listMetadata
        }
    }
}

extension WorkOS.ProtectedResourcePermissionList.Object {
    public var description: String { rawValue }
}

extension WorkOS.ProtectedResourcePermissionList {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension WorkOS.ProtectedResourcePermissionList {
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
