public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationApiKeyList: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.OrganizationApiKeyList.Object
        public var data: [WorkOS.OrganizationApiKey]
        public var listMetadata: WorkOS.OrganizationApiKeyList.ListMetadata

        public init(data: [WorkOS.OrganizationApiKey], listMetadata: WorkOS.OrganizationApiKeyList.ListMetadata) {
            self.data = data
            self.listMetadata = listMetadata
            self.object = .list
        }

        private init(object: WorkOS.OrganizationApiKeyList.Object, data: [WorkOS.OrganizationApiKey], listMetadata: WorkOS.OrganizationApiKeyList.ListMetadata) {
            self.object = object
            self.data = data
            self.listMetadata = listMetadata
        }
    }
}

extension WorkOS.OrganizationApiKeyList.Object {
    public var description: String { rawValue }
}

extension WorkOS.OrganizationApiKeyList {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension WorkOS.OrganizationApiKeyList {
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
