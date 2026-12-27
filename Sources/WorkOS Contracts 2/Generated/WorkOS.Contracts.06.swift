public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts2.Directories {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            func list(id: String, _ query: WorkOSContracts2.Directories.Groups.Request.ListQuery) async throws(WorkOS.Failure) -> WorkOSContracts2.Directories.Groups.Reply.List
            func get(id: String, groupId: String) async throws(WorkOS.Failure) -> WorkOS.DirectoryGroup
        }
    }
}

extension WorkOSContracts2.Directories.Groups: HTTP.Interface {}

extension WorkOSContracts2.Directories.Groups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "directories"
        \.id
        "groups"
        HTTP.Query.form(WorkOSContracts2.Directories.Groups.Request.ListQuery.self)
    }
}

extension WorkOSContracts2.Directories.Groups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "directories"
        \.id
        "groups"
        \.groupId
    }
}

extension WorkOSContracts2.Directories.Groups {
    public enum Request {}
}

extension WorkOSContracts2.Directories.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var before: String?
        public var after: String?
        public var limit: Int64?
        public var order: WorkOSContracts2.Directories.Groups.Request.ListQuery.Order?
        public var user: String?

        public init(before: String? = nil, after: String? = nil, limit: Int64? = nil, order: WorkOSContracts2.Directories.Groups.Request.ListQuery.Order? = nil, user: String? = nil) {
            self.before = before
            self.after = after
            self.limit = limit
            self.order = order
            self.user = user
        }
    }
}

extension WorkOSContracts2.Directories.Groups {
    public enum Reply {}
}

extension WorkOSContracts2.Directories.Groups.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var listMetadata: WorkOSContracts2.Directories.Groups.Reply.List.ListMetadata?
        public var data: [WorkOS.DirectoryGroup]?

        public init(object: String? = nil, listMetadata: WorkOSContracts2.Directories.Groups.Reply.List.ListMetadata? = nil, data: [WorkOS.DirectoryGroup]? = nil) {
            self.object = object
            self.listMetadata = listMetadata
            self.data = data
        }
    }
}

extension WorkOSContracts2.Directories.Groups.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension WorkOSContracts2.Directories.Groups.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case normal
        case desc
        case asc
    }
}

extension WorkOSContracts2.Directories.Groups.Reply.List {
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
