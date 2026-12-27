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
    public struct DirectoryGroups: DirectoryGroups.Interface, Sendable {
        public protocol Interface {
            func list(_ query: WorkOSContracts2.DirectoryGroups.Request.ListQuery) async throws(WorkOS.Failure) -> WorkOS.DirectoryGroupList
            func get(id: String) async throws(WorkOS.Failure) -> WorkOS.DirectoryGroup
        }
    }
}

extension WorkOSContracts2.DirectoryGroups: HTTP.Interface {}

extension WorkOSContracts2.DirectoryGroups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "directory_groups"
        HTTP.Query.form(WorkOSContracts2.DirectoryGroups.Request.ListQuery.self)
    }
}

extension WorkOSContracts2.DirectoryGroups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "directory_groups"
        \.id
    }
}

extension WorkOSContracts2.DirectoryGroups {
    public enum Request {}
}

extension WorkOSContracts2.DirectoryGroups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var before: String?
        public var after: String?
        public var limit: Int64?
        public var order: WorkOSContracts2.DirectoryGroups.Request.ListQuery.Order?
        public var directory: String?
        public var user: String?

        public init(
            before: String? = nil,
            after: String? = nil,
            limit: Int64? = nil,
            order: WorkOSContracts2.DirectoryGroups.Request.ListQuery.Order? = nil,
            directory: String? = nil,
            user: String? = nil
        ) {
            self.before = before
            self.after = after
            self.limit = limit
            self.order = order
            self.directory = directory
            self.user = user
        }
    }
}

extension WorkOSContracts2.DirectoryGroups.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension WorkOSContracts2.DirectoryGroups.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case normal
        case desc
        case asc
    }
}
