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

extension WorkOSContracts3.UserManagement {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LogoutUris: LogoutUris.Interface, Sendable {
        public protocol Interface {
            func list(_ query: WorkOSContracts3.UserManagement.LogoutUris.Request.ListQuery) async throws(WorkOS.Failure) -> WorkOSContracts3.UserManagement.LogoutUris.Reply.List
            func create(_ request: WorkOSContracts3.UserManagement.LogoutUris.Request.Create) async throws(WorkOS.Failure) -> WorkOS.LogoutUri
            func delete(id: String) async throws(WorkOS.Failure)
        }
    }
}

extension WorkOSContracts3.UserManagement.LogoutUris: HTTP.Interface {}

extension WorkOSContracts3.UserManagement.LogoutUris.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "user_management/logout_uris"
        HTTP.Query.form(WorkOSContracts3.UserManagement.LogoutUris.Request.ListQuery.self)
    }
}

extension WorkOSContracts3.UserManagement.LogoutUris.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "user_management/logout_uris"
        HTTP.Body.json(WorkOSContracts3.UserManagement.LogoutUris.Request.Create.self)
    }
}

extension WorkOSContracts3.UserManagement.LogoutUris.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "user_management/logout_uris"
        \.id
    }
}

extension WorkOSContracts3.UserManagement.LogoutUris {
    public enum Request {}
}

extension WorkOSContracts3.UserManagement.LogoutUris.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var before: String?
        public var after: String?
        public var limit: Int64?
        public var order: WorkOSContracts3.UserManagement.LogoutUris.Request.ListQuery.Order?

        public init(before: String? = nil, after: String? = nil, limit: Int64? = nil, order: WorkOSContracts3.UserManagement.LogoutUris.Request.ListQuery.Order? = nil) {
            self.before = before
            self.after = after
            self.limit = limit
            self.order = order
        }
    }
}

extension WorkOSContracts3.UserManagement.LogoutUris.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var uri: String

        public init(uri: String) {
            self.uri = uri
        }
    }
}

extension WorkOSContracts3.UserManagement.LogoutUris {
    public enum Reply {}
}

extension WorkOSContracts3.UserManagement.LogoutUris.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var listMetadata: WorkOSContracts3.UserManagement.LogoutUris.Reply.List.ListMetadata?
        public var data: [WorkOS.LogoutUri]?

        public init(object: String? = nil, listMetadata: WorkOSContracts3.UserManagement.LogoutUris.Reply.List.ListMetadata? = nil, data: [WorkOS.LogoutUri]? = nil) {
            self.object = object
            self.listMetadata = listMetadata
            self.data = data
        }
    }
}

extension WorkOSContracts3.UserManagement.LogoutUris.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension WorkOSContracts3.UserManagement.LogoutUris.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case normal
        case desc
        case asc
    }
}

extension WorkOSContracts3.UserManagement.LogoutUris.Reply.List {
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
