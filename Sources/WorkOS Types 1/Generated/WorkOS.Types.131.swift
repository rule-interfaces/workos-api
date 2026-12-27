public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserAuthenticationFactorList: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.UserAuthenticationFactorList.Object
        public var data: [WorkOS.AuthenticationFactor]
        public var listMetadata: WorkOS.UserAuthenticationFactorList.ListMetadata

        public init(data: [WorkOS.AuthenticationFactor], listMetadata: WorkOS.UserAuthenticationFactorList.ListMetadata) {
            self.data = data
            self.listMetadata = listMetadata
            self.object = .list
        }

        private init(object: WorkOS.UserAuthenticationFactorList.Object, data: [WorkOS.AuthenticationFactor], listMetadata: WorkOS.UserAuthenticationFactorList.ListMetadata) {
            self.object = object
            self.data = data
            self.listMetadata = listMetadata
        }
    }
}

extension WorkOS.UserAuthenticationFactorList.Object {
    public var description: String { rawValue }
}

extension WorkOS.UserAuthenticationFactorList {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension WorkOS.UserAuthenticationFactorList {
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
