public import JSON
public import JSON_Macros
public import WorkOS_Types_1

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserOrganizationMembershipList: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.UserOrganizationMembershipList.Object
        public var data: [WorkOS.UserOrganizationMembership]
        public var listMetadata: WorkOS.UserOrganizationMembershipList.ListMetadata

        public init(data: [WorkOS.UserOrganizationMembership], listMetadata: WorkOS.UserOrganizationMembershipList.ListMetadata) {
            self.data = data
            self.listMetadata = listMetadata
            self.object = .list
        }

        private init(object: WorkOS.UserOrganizationMembershipList.Object, data: [WorkOS.UserOrganizationMembership], listMetadata: WorkOS.UserOrganizationMembershipList.ListMetadata) {
            self.object = object
            self.data = data
            self.listMetadata = listMetadata
        }
    }
}

extension WorkOS.UserOrganizationMembershipList.Object {
    public var description: String { rawValue }
}

extension WorkOS.UserOrganizationMembershipList {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension WorkOS.UserOrganizationMembershipList {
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
