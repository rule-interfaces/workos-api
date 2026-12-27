public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizationPermissionList: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.AuthorizationPermissionList.Object
        public var data: [WorkOS.AuthorizationPermission]
        public var listMetadata: WorkOS.AuthorizationPermissionList.ListMetadata

        public init(data: [WorkOS.AuthorizationPermission], listMetadata: WorkOS.AuthorizationPermissionList.ListMetadata) {
            self.data = data
            self.listMetadata = listMetadata
            self.object = .list
        }

        private init(object: WorkOS.AuthorizationPermissionList.Object, data: [WorkOS.AuthorizationPermission], listMetadata: WorkOS.AuthorizationPermissionList.ListMetadata) {
            self.object = object
            self.data = data
            self.listMetadata = listMetadata
        }
    }
}

extension WorkOS.AuthorizationPermissionList.Object {
    public var description: String { rawValue }
}

extension WorkOS.AuthorizationPermissionList {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension WorkOS.AuthorizationPermissionList {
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
