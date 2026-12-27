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
    public struct AuthkitOauthResources: AuthkitOauthResources.Interface, Sendable {
        public protocol Interface {
            func list(_ query: WorkOSContracts3.UserManagement.AuthkitOauthResources.Request.ListQuery) async throws(WorkOS.Failure) -> WorkOSContracts3.UserManagement.AuthkitOauthResources.Reply.List
            func create(_ request: WorkOSContracts3.UserManagement.AuthkitOauthResources.Request.Create) async throws(WorkOS.Failure) -> WorkOS.AuthkitOauthResource
            func delete(id: String) async throws(WorkOS.Failure)
        }
    }
}

extension WorkOSContracts3.UserManagement.AuthkitOauthResources: HTTP.Interface {}

extension WorkOSContracts3.UserManagement.AuthkitOauthResources.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "user_management/authkit_oauth_resources"
        HTTP.Query.form(WorkOSContracts3.UserManagement.AuthkitOauthResources.Request.ListQuery.self)
    }
}

extension WorkOSContracts3.UserManagement.AuthkitOauthResources.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "user_management/authkit_oauth_resources"
        HTTP.Body.json(WorkOSContracts3.UserManagement.AuthkitOauthResources.Request.Create.self)
    }
}

extension WorkOSContracts3.UserManagement.AuthkitOauthResources.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "user_management/authkit_oauth_resources"
        \.id
    }
}

extension WorkOSContracts3.UserManagement.AuthkitOauthResources {
    public enum Request {}
}

extension WorkOSContracts3.UserManagement.AuthkitOauthResources.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var before: String?
        public var after: String?
        public var limit: Int64?
        public var order: WorkOSContracts3.UserManagement.AuthkitOauthResources.Request.ListQuery.Order?

        public init(before: String? = nil, after: String? = nil, limit: Int64? = nil, order: WorkOSContracts3.UserManagement.AuthkitOauthResources.Request.ListQuery.Order? = nil) {
            self.before = before
            self.after = after
            self.limit = limit
            self.order = order
        }
    }
}

extension WorkOSContracts3.UserManagement.AuthkitOauthResources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var uri: String
        public var `default`: Bool?

        public init(uri: String, default: Bool? = nil) {
            self.uri = uri
            self.`default` = `default`
        }
    }
}

extension WorkOSContracts3.UserManagement.AuthkitOauthResources {
    public enum Reply {}
}

extension WorkOSContracts3.UserManagement.AuthkitOauthResources.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var listMetadata: WorkOSContracts3.UserManagement.AuthkitOauthResources.Reply.List.ListMetadata?
        public var data: [WorkOS.AuthkitOauthResource]?

        public init(object: String? = nil, listMetadata: WorkOSContracts3.UserManagement.AuthkitOauthResources.Reply.List.ListMetadata? = nil, data: [WorkOS.AuthkitOauthResource]? = nil) {
            self.object = object
            self.listMetadata = listMetadata
            self.data = data
        }
    }
}

extension WorkOSContracts3.UserManagement.AuthkitOauthResources.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension WorkOSContracts3.UserManagement.AuthkitOauthResources.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case normal
        case desc
        case asc
    }
}

extension WorkOSContracts3.UserManagement.AuthkitOauthResources.Reply.List {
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
