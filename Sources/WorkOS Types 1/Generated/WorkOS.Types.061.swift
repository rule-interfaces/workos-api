public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataIntegrationList: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.DataIntegrationList.Object
        public var data: [WorkOS.DataIntegration]
        public var listMetadata: WorkOS.DataIntegrationList.ListMetadata

        public init(data: [WorkOS.DataIntegration], listMetadata: WorkOS.DataIntegrationList.ListMetadata) {
            self.data = data
            self.listMetadata = listMetadata
            self.object = .list
        }

        private init(object: WorkOS.DataIntegrationList.Object, data: [WorkOS.DataIntegration], listMetadata: WorkOS.DataIntegrationList.ListMetadata) {
            self.object = object
            self.data = data
            self.listMetadata = listMetadata
        }
    }
}

extension WorkOS.DataIntegrationList.Object {
    public var description: String { rawValue }
}

extension WorkOS.DataIntegrationList {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension WorkOS.DataIntegrationList {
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
