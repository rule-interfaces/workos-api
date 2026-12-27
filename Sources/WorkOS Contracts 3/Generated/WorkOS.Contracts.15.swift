public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts3.UserManagement {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OrganizationMemberships: OrganizationMemberships.Interface, Sendable {
        public protocol Interface {
            var deactivate: WorkOSContracts3.UserManagement.OrganizationMemberships.Deactivate { get }
            var reactivate: WorkOSContracts3.UserManagement.OrganizationMemberships.Reactivate { get }
            var groups: WorkOSContracts3.UserManagement.OrganizationMemberships.Groups { get }
            func list(_ query: WorkOSContracts3.UserManagement.OrganizationMemberships.Request.ListQuery) async throws(WorkOS.Failure) -> WorkOS.UserOrganizationMembershipList
            func create(
                _ request: WorkOSContracts3.UserManagement.OrganizationMemberships.Request.Create
            ) async throws(WorkOS.Failure) -> WorkOSContracts3.UserManagement.OrganizationMemberships.Reply.Create
            func get(id: String) async throws(WorkOS.Failure) -> WorkOS.UserOrganizationMembership
            func update(id: String, _ request: WorkOSContracts3.UserManagement.OrganizationMemberships.Request.Update) async throws(WorkOS.Failure) -> WorkOS.UserOrganizationMembership
            func delete(id: String) async throws(WorkOS.Failure)
        }
    }
}

extension WorkOSContracts3.UserManagement.OrganizationMemberships: HTTP.Interface {}

extension WorkOSContracts3.UserManagement.OrganizationMemberships.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "user_management/organization_memberships"
        HTTP.Query.form(WorkOSContracts3.UserManagement.OrganizationMemberships.Request.ListQuery.self)
    }
}

extension WorkOSContracts3.UserManagement.OrganizationMemberships.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "user_management/organization_memberships"
        HTTP.Body.json(WorkOSContracts3.UserManagement.OrganizationMemberships.Request.Create.self)
    }
}

extension WorkOSContracts3.UserManagement.OrganizationMemberships.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "user_management/organization_memberships"
        \.id
    }
}

extension WorkOSContracts3.UserManagement.OrganizationMemberships.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "user_management/organization_memberships"
        \.id
        HTTP.Body.json(WorkOSContracts3.UserManagement.OrganizationMemberships.Request.Update.self)
    }
}

extension WorkOSContracts3.UserManagement.OrganizationMemberships.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "user_management/organization_memberships"
        \.id
    }
}

extension WorkOSContracts3.UserManagement.OrganizationMemberships {
    public enum Request {}
}

extension WorkOSContracts3.UserManagement.OrganizationMemberships.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var before: String?
        public var after: String?
        public var limit: Int64?
        public var order: WorkOSContracts3.UserManagement.OrganizationMemberships.Request.ListQuery.Order?
        public var organizationId: String?
        public var statuses: WorkOS.Joined<WorkOSContracts3.UserManagement.OrganizationMemberships.Request.ListQuery.Statuses>?
        public var userId: String?

        public init(
            before: String? = nil,
            after: String? = nil,
            limit: Int64? = nil,
            order: WorkOSContracts3.UserManagement.OrganizationMemberships.Request.ListQuery.Order? = nil,
            organizationId: String? = nil,
            statuses: WorkOS.Joined<WorkOSContracts3.UserManagement.OrganizationMemberships.Request.ListQuery.Statuses>? = nil,
            userId: String? = nil
        ) {
            self.before = before
            self.after = after
            self.limit = limit
            self.order = order
            self.organizationId = organizationId
            self.statuses = statuses
            self.userId = userId
        }
    }
}

extension WorkOSContracts3.UserManagement.OrganizationMemberships.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var userId: String
        public var organizationId: String
        public var roleSlug: String?
        public var roleSlugs: [String]?

        public init(userId: String, organizationId: String, roleSlug: String? = nil, roleSlugs: [String]? = nil) {
            self.userId = userId
            self.organizationId = organizationId
            self.roleSlug = roleSlug
            self.roleSlugs = roleSlugs
        }
    }
}

extension WorkOSContracts3.UserManagement.OrganizationMemberships.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var roleSlug: String?
        public var roleSlugs: [String]?

        public init(roleSlug: String? = nil, roleSlugs: [String]? = nil) {
            self.roleSlug = roleSlug
            self.roleSlugs = roleSlugs
        }
    }
}

extension WorkOSContracts3.UserManagement.OrganizationMemberships {
    public enum Reply {}
}

extension WorkOSContracts3.UserManagement.OrganizationMemberships.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public let object: WorkOSContracts3.UserManagement.OrganizationMemberships.Reply.Create.Object
        public var id: String
        public var userId: String
        public var organizationId: String
        public var status: WorkOSContracts3.UserManagement.OrganizationMemberships.Reply.Create.Status
        public var directoryManaged: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var role: WorkOS.SlimRole
        public var roles: [WorkOS.SlimRole]
        public var user: WorkOS.User
        public var organizationName: String?
        public var customAttributes: JSON?

        public init(
            id: String,
            userId: String,
            organizationId: String,
            status: WorkOSContracts3.UserManagement.OrganizationMemberships.Reply.Create.Status,
            directoryManaged: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            role: WorkOS.SlimRole,
            roles: [WorkOS.SlimRole],
            user: WorkOS.User,
            organizationName: String? = nil,
            customAttributes: JSON? = nil
        ) {
            self.id = id
            self.userId = userId
            self.organizationId = organizationId
            self.status = status
            self.directoryManaged = directoryManaged
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.role = role
            self.roles = roles
            self.user = user
            self.organizationName = organizationName
            self.customAttributes = customAttributes
            self.object = .organizationMembership
        }

        private init(
            object: WorkOSContracts3.UserManagement.OrganizationMemberships.Reply.Create.Object,
            id: String,
            userId: String,
            organizationId: String,
            status: WorkOSContracts3.UserManagement.OrganizationMemberships.Reply.Create.Status,
            directoryManaged: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            role: WorkOS.SlimRole,
            roles: [WorkOS.SlimRole],
            user: WorkOS.User,
            organizationName: String?,
            customAttributes: JSON?
        ) {
            self.object = object
            self.id = id
            self.userId = userId
            self.organizationId = organizationId
            self.status = status
            self.directoryManaged = directoryManaged
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.role = role
            self.roles = roles
            self.user = user
            self.organizationName = organizationName
            self.customAttributes = customAttributes
        }
    }
}

extension WorkOSContracts3.UserManagement.OrganizationMemberships.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension WorkOSContracts3.UserManagement.OrganizationMemberships.Request.ListQuery.Statuses {
    public var description: String { rawValue }
}

extension WorkOSContracts3.UserManagement.OrganizationMemberships.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case normal
        case desc
        case asc
    }
}

extension WorkOSContracts3.UserManagement.OrganizationMemberships.Request.ListQuery {
    public enum Statuses: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case inactive
        case pending
    }
}

extension WorkOSContracts3.UserManagement.OrganizationMemberships.Reply.Create.Object {
    public var description: String { rawValue }
}

extension WorkOSContracts3.UserManagement.OrganizationMemberships.Reply.Create.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension WorkOSContracts3.UserManagement.OrganizationMemberships.Reply.Create {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationMembership = "organization_membership"
    }
}

extension WorkOSContracts3.UserManagement.OrganizationMemberships.Reply.Create {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}
