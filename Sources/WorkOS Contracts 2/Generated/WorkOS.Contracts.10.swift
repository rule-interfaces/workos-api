public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DirectoryUsers: DirectoryUsers.Interface, Sendable {
        public protocol Interface {
            func list(_ query: WorkOSContracts2.DirectoryUsers.Request.ListQuery) async throws(WorkOS.Failure) -> WorkOS.DirectoryUserList
            func get(id: String) async throws(WorkOS.Failure) -> WorkOS.DirectoryUserWithGroups
        }
    }
}

extension WorkOSContracts2.DirectoryUsers: HTTP.Interface {}

extension WorkOSContracts2.DirectoryUsers.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "directory_users"
        HTTP.Query.form(WorkOSContracts2.DirectoryUsers.Request.ListQuery.self)
    }
}

extension WorkOSContracts2.DirectoryUsers.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "directory_users"
        \.id
    }
}

extension WorkOSContracts2.DirectoryUsers {
    public enum Request {}
}

extension WorkOSContracts2.DirectoryUsers.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var before: String?
        public var after: String?
        public var limit: Int64?
        public var order: WorkOSContracts2.DirectoryUsers.Request.ListQuery.Order?
        public var directory: String?
        public var group: String?
        public var idpId: String?
        public var email: String?

        public init(
            before: String? = nil,
            after: String? = nil,
            limit: Int64? = nil,
            order: WorkOSContracts2.DirectoryUsers.Request.ListQuery.Order? = nil,
            directory: String? = nil,
            group: String? = nil,
            idpId: String? = nil,
            email: String? = nil
        ) {
            self.before = before
            self.after = after
            self.limit = limit
            self.order = order
            self.directory = directory
            self.group = group
            self.idpId = idpId
            self.email = email
        }
    }
}

extension WorkOSContracts2.DirectoryUsers.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension WorkOSContracts2.DirectoryUsers.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case normal
        case desc
        case asc
    }
}
