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

extension WorkOSContracts1.Authorization.Groups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RoleAssignments: RoleAssignments.Interface, Sendable {
        public protocol Interface {
            func list(groupId: String, _ query: WorkOSContracts1.Authorization.Groups.RoleAssignments.Request.ListQuery) async throws(WorkOS.Failure) -> WorkOS.GroupRoleAssignmentList
            func create(groupId: String, _ request: WorkOSContracts1.Authorization.Groups.RoleAssignments.Request.Create) async throws(WorkOS.Failure) -> WorkOS.GroupRoleAssignment
            func replace(groupId: String, _ request: WorkOSContracts1.Authorization.Groups.RoleAssignments.Request.Replace) async throws(WorkOS.Failure) -> WorkOS.GroupRoleAssignmentList
            func update(groupId: String, _ request: WorkOSContracts1.Authorization.Groups.RoleAssignments.Request.Update) async throws(WorkOS.Failure)
            func delete(groupId: String, _ request: WorkOSContracts1.Authorization.Groups.RoleAssignments.Request.DeleteGroupIdRequest) async throws(WorkOS.Failure)
            func get(groupId: String, roleAssignmentId: String) async throws(WorkOS.Failure) -> WorkOS.GroupRoleAssignment
            func delete(groupId: String, roleAssignmentId: String) async throws(WorkOS.Failure)
        }
    }
}

extension WorkOSContracts1.Authorization.Groups.RoleAssignments: HTTP.Interface {}

extension WorkOSContracts1.Authorization.Groups.RoleAssignments.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "authorization/groups"
        \.groupId
        "role_assignments"
        HTTP.Query.form(WorkOSContracts1.Authorization.Groups.RoleAssignments.Request.ListQuery.self)
    }
}

extension WorkOSContracts1.Authorization.Groups.RoleAssignments.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "authorization/groups"
        \.groupId
        "role_assignments"
        HTTP.Body.json(WorkOSContracts1.Authorization.Groups.RoleAssignments.Request.Create.self)
    }
}

extension WorkOSContracts1.Authorization.Groups.RoleAssignments.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "authorization/groups"
        \.groupId
        "role_assignments"
        HTTP.Body.json(WorkOSContracts1.Authorization.Groups.RoleAssignments.Request.Replace.self)
    }
}

extension WorkOSContracts1.Authorization.Groups.RoleAssignments.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "authorization/groups"
        \.groupId
        "role_assignments"
        HTTP.Body.json(WorkOSContracts1.Authorization.Groups.RoleAssignments.Request.Update.self)
    }
}

extension WorkOSContracts1.Authorization.Groups.RoleAssignments.DeleteGroupIdRequest: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "authorization/groups"
        \.groupId
        "role_assignments"
        HTTP.Body.json(WorkOSContracts1.Authorization.Groups.RoleAssignments.Request.DeleteGroupIdRequest.self)
    }
}

extension WorkOSContracts1.Authorization.Groups.RoleAssignments.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "authorization/groups"
        \.groupId
        "role_assignments"
        \.roleAssignmentId
    }
}

extension WorkOSContracts1.Authorization.Groups.RoleAssignments.DeleteGroupIdRoleAssignmentId: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "authorization/groups"
        \.groupId
        "role_assignments"
        \.roleAssignmentId
    }
}

extension WorkOSContracts1.Authorization.Groups.RoleAssignments {
    public enum Request {}
}

extension WorkOSContracts1.Authorization.Groups.RoleAssignments.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var before: String?
        public var after: String?
        public var limit: Int64?
        public var order: WorkOSContracts1.Authorization.Groups.RoleAssignments.Request.ListQuery.Order?

        public init(before: String? = nil, after: String? = nil, limit: Int64? = nil, order: WorkOSContracts1.Authorization.Groups.RoleAssignments.Request.ListQuery.Order? = nil) {
            self.before = before
            self.after = after
            self.limit = limit
            self.order = order
        }
    }
}

extension WorkOSContracts1.Authorization.Groups.RoleAssignments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var roleSlug: String
        public var resourceId: String?
        public var resourceExternalId: String?
        public var resourceTypeSlug: String?

        public init(roleSlug: String, resourceId: String? = nil, resourceExternalId: String? = nil, resourceTypeSlug: String? = nil) {
            self.roleSlug = roleSlug
            self.resourceId = resourceId
            self.resourceExternalId = resourceExternalId
            self.resourceTypeSlug = resourceTypeSlug
        }
    }
}

extension WorkOSContracts1.Authorization.Groups.RoleAssignments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var roleAssignments: [WorkOS.ReplaceGroupRoleAssignmentEntry]

        public init(roleAssignments: [WorkOS.ReplaceGroupRoleAssignmentEntry]) {
            self.roleAssignments = roleAssignments
        }
    }
}

extension WorkOSContracts1.Authorization.Groups.RoleAssignments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var add: [WorkOS.ReplaceGroupRoleAssignmentEntry]?
        public var remove: [WorkOS.ReplaceGroupRoleAssignmentEntry]?

        public init(add: [WorkOS.ReplaceGroupRoleAssignmentEntry]? = nil, remove: [WorkOS.ReplaceGroupRoleAssignmentEntry]? = nil) {
            self.add = add
            self.remove = remove
        }
    }
}

extension WorkOSContracts1.Authorization.Groups.RoleAssignments.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteGroupIdRequest: Hashable, Sendable, JSON.Coded {
        public var roleSlug: String
        public var resourceId: String?
        public var resourceExternalId: String?
        public var resourceTypeSlug: String?

        public init(roleSlug: String, resourceId: String? = nil, resourceExternalId: String? = nil, resourceTypeSlug: String? = nil) {
            self.roleSlug = roleSlug
            self.resourceId = resourceId
            self.resourceExternalId = resourceExternalId
            self.resourceTypeSlug = resourceTypeSlug
        }
    }
}

extension WorkOSContracts1.Authorization.Groups.RoleAssignments.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension WorkOSContracts1.Authorization.Groups.RoleAssignments.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case normal
        case desc
        case asc
    }
}
