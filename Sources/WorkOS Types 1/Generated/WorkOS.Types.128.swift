public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserApiKeyList: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.UserApiKeyList.Object
        public var data: [WorkOS.UserApiKey]
        public var listMetadata: WorkOS.UserApiKeyList.ListMetadata

        public init(data: [WorkOS.UserApiKey], listMetadata: WorkOS.UserApiKeyList.ListMetadata) {
            self.data = data
            self.listMetadata = listMetadata
            self.object = .list
        }

        private init(object: WorkOS.UserApiKeyList.Object, data: [WorkOS.UserApiKey], listMetadata: WorkOS.UserApiKeyList.ListMetadata) {
            self.object = object
            self.data = data
            self.listMetadata = listMetadata
        }
    }
}

extension WorkOS.UserApiKeyList.Object {
    public var description: String { rawValue }
}

extension WorkOS.UserApiKeyList {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension WorkOS.UserApiKeyList {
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
