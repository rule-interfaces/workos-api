public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts2.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Groups: Groups.Interface, Sendable {
        public protocol Interface {
            var organizationMemberships: WorkOSContracts2.Organizations.Groups.OrganizationMemberships { get }
            func list(id: String, _ query: WorkOSContracts2.Organizations.Groups.Request.ListQuery) async throws(WorkOS.Failure) -> WorkOS.GroupList
            func create(id: String, _ request: WorkOSContracts2.Organizations.Groups.Request.Create) async throws(WorkOS.Failure) -> WorkOS.Group
            func get(id: String, groupId: String) async throws(WorkOS.Failure) -> WorkOS.Group
            func update(id: String, groupId: String, _ request: WorkOSContracts2.Organizations.Groups.Request.Update) async throws(WorkOS.Failure) -> WorkOS.Group
            func delete(id: String, groupId: String) async throws(WorkOS.Failure)
        }
    }
}

extension WorkOSContracts2.Organizations.Groups: HTTP.Interface {}

extension WorkOSContracts2.Organizations.Groups.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("organizations/external_id/{}")
        "organizations"
        \.id
        "groups"
        HTTP.Query.form(WorkOSContracts2.Organizations.Groups.Request.ListQuery.self)
    }
}

extension WorkOSContracts2.Organizations.Groups.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "organizations"
        \.id
        "groups"
        HTTP.Body.json(WorkOSContracts2.Organizations.Groups.Request.Create.self)
    }
}

extension WorkOSContracts2.Organizations.Groups.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "organizations"
        \.id
        "groups"
        \.groupId
    }
}

extension WorkOSContracts2.Organizations.Groups.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "organizations"
        \.id
        "groups"
        \.groupId
        HTTP.Body.json(WorkOSContracts2.Organizations.Groups.Request.Update.self)
    }
}

extension WorkOSContracts2.Organizations.Groups.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "organizations"
        \.id
        "groups"
        \.groupId
    }
}

extension WorkOSContracts2.Organizations.Groups {
    public enum Request {}
}

extension WorkOSContracts2.Organizations.Groups.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var before: String?
        public var after: String?
        public var limit: Int64?
        public var order: WorkOSContracts2.Organizations.Groups.Request.ListQuery.Order?
        public var search: String?

        public init(before: String? = nil, after: String? = nil, limit: Int64? = nil, order: WorkOSContracts2.Organizations.Groups.Request.ListQuery.Order? = nil, search: String? = nil) {
            self.before = before
            self.after = after
            self.limit = limit
            self.order = order
            self.search = search
        }
    }
}

extension WorkOSContracts2.Organizations.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?

        public init(name: String, description: String? = nil) {
            self.name = name
            self.description = description
        }
    }
}

extension WorkOSContracts2.Organizations.Groups.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?

        public init(name: String? = nil, description: String? = nil) {
            self.name = name
            self.description = description
        }
    }
}

extension WorkOSContracts2.Organizations.Groups.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension WorkOSContracts2.Organizations.Groups.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case normal
        case desc
        case asc
    }
}
