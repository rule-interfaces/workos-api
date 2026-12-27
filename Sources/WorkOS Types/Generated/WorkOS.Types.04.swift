public import JSON
public import JSON_Macros
public import WorkOS_Types_1
public import WorkOS_Types_2

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventList: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.EventList.Object
        public var data: [WorkOS.Event]
        public var listMetadata: WorkOS.EventList.ListMetadata

        public init(data: [WorkOS.Event], listMetadata: WorkOS.EventList.ListMetadata) {
            self.data = data
            self.listMetadata = listMetadata
            self.object = .list
        }

        private init(object: WorkOS.EventList.Object, data: [WorkOS.Event], listMetadata: WorkOS.EventList.ListMetadata) {
            self.object = object
            self.data = data
            self.listMetadata = listMetadata
        }
    }
}

extension WorkOS.EventList.Object {
    public var description: String { rawValue }
}

extension WorkOS.EventList {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension WorkOS.EventList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListMetadata: Hashable, Sendable, JSON.Coded {
        public var after: String?

        public init(after: String? = nil) {
            self.after = after
        }
    }
}
