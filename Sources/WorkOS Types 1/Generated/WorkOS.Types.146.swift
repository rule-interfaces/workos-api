public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookEndpointList: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.WebhookEndpointList.Object
        public var data: [WorkOS.WebhookEndpoint]
        public var listMetadata: WorkOS.WebhookEndpointList.ListMetadata

        public init(data: [WorkOS.WebhookEndpoint], listMetadata: WorkOS.WebhookEndpointList.ListMetadata) {
            self.data = data
            self.listMetadata = listMetadata
            self.object = .list
        }

        private init(object: WorkOS.WebhookEndpointList.Object, data: [WorkOS.WebhookEndpoint], listMetadata: WorkOS.WebhookEndpointList.ListMetadata) {
            self.object = object
            self.data = data
            self.listMetadata = listMetadata
        }
    }
}

extension WorkOS.WebhookEndpointList.Object {
    public var description: String { rawValue }
}

extension WorkOS.WebhookEndpointList {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension WorkOS.WebhookEndpointList {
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
