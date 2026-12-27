public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlagList: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.FlagList.Object
        public var data: [WorkOS.Flag]
        public var listMetadata: WorkOS.FlagList.ListMetadata

        public init(data: [WorkOS.Flag], listMetadata: WorkOS.FlagList.ListMetadata) {
            self.data = data
            self.listMetadata = listMetadata
            self.object = .list
        }

        private init(object: WorkOS.FlagList.Object, data: [WorkOS.Flag], listMetadata: WorkOS.FlagList.ListMetadata) {
            self.object = object
            self.data = data
            self.listMetadata = listMetadata
        }
    }
}

extension WorkOS.FlagList.Object {
    public var description: String { rawValue }
}

extension WorkOS.FlagList {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension WorkOS.FlagList {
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
