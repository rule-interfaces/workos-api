public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationList: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.OrganizationList.Object
        public var data: [WorkOS.Organization]
        public var listMetadata: WorkOS.OrganizationList.ListMetadata

        public init(data: [WorkOS.Organization], listMetadata: WorkOS.OrganizationList.ListMetadata) {
            self.data = data
            self.listMetadata = listMetadata
            self.object = .list
        }

        private init(object: WorkOS.OrganizationList.Object, data: [WorkOS.Organization], listMetadata: WorkOS.OrganizationList.ListMetadata) {
            self.object = object
            self.data = data
            self.listMetadata = listMetadata
        }
    }
}

extension WorkOS.OrganizationList.Object {
    public var description: String { rawValue }
}

extension WorkOS.OrganizationList {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension WorkOS.OrganizationList {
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
