public import JSON
public import JSON_Macros
public import WorkOS_Types_1

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserRoleAssignmentList: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.UserRoleAssignmentList.Object
        public var data: [WorkOS.UserRoleAssignment]
        public var listMetadata: WorkOS.UserRoleAssignmentList.ListMetadata

        public init(data: [WorkOS.UserRoleAssignment], listMetadata: WorkOS.UserRoleAssignmentList.ListMetadata) {
            self.data = data
            self.listMetadata = listMetadata
            self.object = .list
        }

        private init(object: WorkOS.UserRoleAssignmentList.Object, data: [WorkOS.UserRoleAssignment], listMetadata: WorkOS.UserRoleAssignmentList.ListMetadata) {
            self.object = object
            self.data = data
            self.listMetadata = listMetadata
        }
    }
}

extension WorkOS.UserRoleAssignmentList.Object {
    public var description: String { rawValue }
}

extension WorkOS.UserRoleAssignmentList {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension WorkOS.UserRoleAssignmentList {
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
