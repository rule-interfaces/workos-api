public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizationResourceList: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.AuthorizationResourceList.Object
        public var data: [WorkOS.AuthorizationResource]
        public var listMetadata: WorkOS.AuthorizationResourceList.ListMetadata

        public init(data: [WorkOS.AuthorizationResource], listMetadata: WorkOS.AuthorizationResourceList.ListMetadata) {
            self.data = data
            self.listMetadata = listMetadata
            self.object = .list
        }

        private init(object: WorkOS.AuthorizationResourceList.Object, data: [WorkOS.AuthorizationResource], listMetadata: WorkOS.AuthorizationResourceList.ListMetadata) {
            self.object = object
            self.data = data
            self.listMetadata = listMetadata
        }
    }
}

extension WorkOS.AuthorizationResourceList.Object {
    public var description: String { rawValue }
}

extension WorkOS.AuthorizationResourceList {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension WorkOS.AuthorizationResourceList {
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
