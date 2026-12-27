public import JSON
public import JSON_Macros
public import WorkOS_Types_1

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupRoleAssignmentList: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.GroupRoleAssignmentList.Object
        public var data: [WorkOS.GroupRoleAssignment]
        public var listMetadata: WorkOS.GroupRoleAssignmentList.ListMetadata

        public init(data: [WorkOS.GroupRoleAssignment], listMetadata: WorkOS.GroupRoleAssignmentList.ListMetadata) {
            self.data = data
            self.listMetadata = listMetadata
            self.object = .list
        }

        private init(object: WorkOS.GroupRoleAssignmentList.Object, data: [WorkOS.GroupRoleAssignment], listMetadata: WorkOS.GroupRoleAssignmentList.ListMetadata) {
            self.object = object
            self.data = data
            self.listMetadata = listMetadata
        }
    }
}

extension WorkOS.GroupRoleAssignmentList.Object {
    public var description: String { rawValue }
}

extension WorkOS.GroupRoleAssignmentList {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension WorkOS.GroupRoleAssignmentList {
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
