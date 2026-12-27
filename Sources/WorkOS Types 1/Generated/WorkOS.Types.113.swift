public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserInviteList: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.UserInviteList.Object
        public var data: [WorkOS.UserInvite]
        public var listMetadata: WorkOS.UserInviteList.ListMetadata

        public init(data: [WorkOS.UserInvite], listMetadata: WorkOS.UserInviteList.ListMetadata) {
            self.data = data
            self.listMetadata = listMetadata
            self.object = .list
        }

        private init(object: WorkOS.UserInviteList.Object, data: [WorkOS.UserInvite], listMetadata: WorkOS.UserInviteList.ListMetadata) {
            self.object = object
            self.data = data
            self.listMetadata = listMetadata
        }
    }
}

extension WorkOS.UserInviteList.Object {
    public var description: String { rawValue }
}

extension WorkOS.UserInviteList {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension WorkOS.UserInviteList {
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
