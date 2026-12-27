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
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            func list(id: String, _ query: WorkOSContracts2.Directories.Users.Request.ListQuery) async throws(WorkOS.Failure) -> WorkOSContracts2.Directories.Users.Reply.List
            func get(id: String, userId: String) async throws(WorkOS.Failure) -> WorkOS.DirectoryUser
        }
    }
}

extension WorkOSContracts2.Directories.Users: HTTP.Interface {}

extension WorkOSContracts2.Directories.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "directories"
        \.id
        "users"
        HTTP.Query.form(WorkOSContracts2.Directories.Users.Request.ListQuery.self)
    }
}

extension WorkOSContracts2.Directories.Users.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "directories"
        \.id
        "users"
        \.userId
    }
}

extension WorkOSContracts2.Directories.Users {
    public enum Request {}
}

extension WorkOSContracts2.Directories.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var before: String?
        public var after: String?
        public var limit: Int64?
        public var order: WorkOSContracts2.Directories.Users.Request.ListQuery.Order?
        public var group: String?
        public var idpId: String?
        public var email: String?

        public init(
            before: String? = nil,
            after: String? = nil,
            limit: Int64? = nil,
            order: WorkOSContracts2.Directories.Users.Request.ListQuery.Order? = nil,
            group: String? = nil,
            idpId: String? = nil,
            email: String? = nil
        ) {
            self.before = before
            self.after = after
            self.limit = limit
            self.order = order
            self.group = group
            self.idpId = idpId
            self.email = email
        }
    }
}

extension WorkOSContracts2.Directories.Users {
    public enum Reply {}
}

extension WorkOSContracts2.Directories.Users.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var listMetadata: WorkOSContracts2.Directories.Users.Reply.List.ListMetadata?
        public var data: [WorkOS.DirectoryUser]?

        public init(object: String? = nil, listMetadata: WorkOSContracts2.Directories.Users.Reply.List.ListMetadata? = nil, data: [WorkOS.DirectoryUser]? = nil) {
            self.object = object
            self.listMetadata = listMetadata
            self.data = data
        }
    }
}

extension WorkOSContracts2.Directories.Users.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension WorkOSContracts2.Directories.Users.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case normal
        case desc
        case asc
    }
}

extension WorkOSContracts2.Directories.Users.Reply.List {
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
