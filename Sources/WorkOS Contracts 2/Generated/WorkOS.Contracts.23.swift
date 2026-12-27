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

extension WorkOSContracts2.Organizations.Groups {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OrganizationMemberships: OrganizationMemberships.Interface, Sendable {
        public protocol Interface {
            func list(
                id: String,
                groupId: String,
                _ query: WorkOSContracts2.Organizations.Groups.OrganizationMemberships.Request.ListQuery
            ) async throws(WorkOS.Failure) -> WorkOS.UserOrganizationMembershipBaseList
            func create(id: String, groupId: String, _ request: WorkOSContracts2.Organizations.Groups.OrganizationMemberships.Request.Create) async throws(WorkOS.Failure) -> WorkOS.Group
            func update(id: String, groupId: String, _ request: WorkOSContracts2.Organizations.Groups.OrganizationMemberships.Request.Update) async throws(WorkOS.Failure)
            func delete(id: String, groupId: String, omId: String) async throws(WorkOS.Failure)
        }
    }
}

extension WorkOSContracts2.Organizations.Groups.OrganizationMemberships: HTTP.Interface {}

extension WorkOSContracts2.Organizations.Groups.OrganizationMemberships.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "organizations"
        \.id
        "groups"
        \.groupId
        "organization-memberships"
        HTTP.Query.form(WorkOSContracts2.Organizations.Groups.OrganizationMemberships.Request.ListQuery.self)
    }
}

extension WorkOSContracts2.Organizations.Groups.OrganizationMemberships.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "organizations"
        \.id
        "groups"
        \.groupId
        "organization-memberships"
        HTTP.Body.json(WorkOSContracts2.Organizations.Groups.OrganizationMemberships.Request.Create.self)
    }
}

extension WorkOSContracts2.Organizations.Groups.OrganizationMemberships.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "organizations"
        \.id
        "groups"
        \.groupId
        "organization-memberships"
        HTTP.Body.json(WorkOSContracts2.Organizations.Groups.OrganizationMemberships.Request.Update.self)
    }
}

extension WorkOSContracts2.Organizations.Groups.OrganizationMemberships.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "organizations"
        \.id
        "groups"
        \.groupId
        "organization-memberships"
        \.omId
    }
}

extension WorkOSContracts2.Organizations.Groups.OrganizationMemberships {
    public enum Request {}
}

extension WorkOSContracts2.Organizations.Groups.OrganizationMemberships.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var before: String?
        public var after: String?
        public var limit: Int64?
        public var order: WorkOSContracts2.Organizations.Groups.OrganizationMemberships.Request.ListQuery.Order?

        public init(before: String? = nil, after: String? = nil, limit: Int64? = nil, order: WorkOSContracts2.Organizations.Groups.OrganizationMemberships.Request.ListQuery.Order? = nil) {
            self.before = before
            self.after = after
            self.limit = limit
            self.order = order
        }
    }
}

extension WorkOSContracts2.Organizations.Groups.OrganizationMemberships.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var organizationMembershipId: String

        public init(organizationMembershipId: String) {
            self.organizationMembershipId = organizationMembershipId
        }
    }
}

extension WorkOSContracts2.Organizations.Groups.OrganizationMemberships.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var add: [String]?
        public var remove: [String]?

        public init(add: [String]? = nil, remove: [String]? = nil) {
            self.add = add
            self.remove = remove
        }
    }
}

extension WorkOSContracts2.Organizations.Groups.OrganizationMemberships.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension WorkOSContracts2.Organizations.Groups.OrganizationMemberships.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case normal
        case desc
        case asc
    }
}
