public import JSON
public import JSON_Macros
public import WorkOS_Types_1

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserOrganizationMembershipBaseWithUserList: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.UserOrganizationMembershipBaseWithUserList.Object
        public var data: [WorkOS.UserOrganizationMembershipBaseWithUser]
        public var listMetadata: WorkOS.UserOrganizationMembershipBaseWithUserList.ListMetadata

        public init(data: [WorkOS.UserOrganizationMembershipBaseWithUser], listMetadata: WorkOS.UserOrganizationMembershipBaseWithUserList.ListMetadata) {
            self.data = data
            self.listMetadata = listMetadata
            self.object = .list
        }

        private init(
            object: WorkOS.UserOrganizationMembershipBaseWithUserList.Object,
            data: [WorkOS.UserOrganizationMembershipBaseWithUser],
            listMetadata: WorkOS.UserOrganizationMembershipBaseWithUserList.ListMetadata
        ) {
            self.object = object
            self.data = data
            self.listMetadata = listMetadata
        }
    }
}

extension WorkOS.UserOrganizationMembershipBaseWithUserList.Object {
    public var description: String { rawValue }
}

extension WorkOS.UserOrganizationMembershipBaseWithUserList {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension WorkOS.UserOrganizationMembershipBaseWithUserList {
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
