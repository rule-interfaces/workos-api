public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoleList: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.RoleList.Object
        public var data: [WorkOS.Role]

        public init(data: [WorkOS.Role]) {
            self.data = data
            self.object = .list
        }

        private init(object: WorkOS.RoleList.Object, data: [WorkOS.Role]) {
            self.object = object
            self.data = data
        }
    }
}

extension WorkOS.RoleList.Object {
    public var description: String { rawValue }
}

extension WorkOS.RoleList {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
