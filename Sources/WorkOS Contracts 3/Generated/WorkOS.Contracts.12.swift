public import Coder
public import HTTP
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

extension WorkOSContracts3.UserManagement.OrganizationMemberships {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Deactivate: Deactivate.Interface, Sendable {
        public protocol Interface {
            func replace(id: String) async throws(WorkOS.Failure) -> WorkOSContracts3.UserManagement.OrganizationMemberships.Deactivate.Reply.Replace
        }
    }
}

extension WorkOSContracts3.UserManagement.OrganizationMemberships.Deactivate: HTTP.Interface {}

extension WorkOSContracts3.UserManagement.OrganizationMemberships.Deactivate.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "user_management/organization_memberships"
        \.id
        "deactivate"
    }
}

extension WorkOSContracts3.UserManagement.OrganizationMemberships.Deactivate {
    public enum Reply {}
}

extension WorkOSContracts3.UserManagement.OrganizationMemberships.Deactivate.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public let object: WorkOSContracts3.UserManagement.OrganizationMemberships.Deactivate.Reply.Replace.Object
        public var id: String
        public var userId: String
        public var organizationId: String
        public var status: WorkOSContracts3.UserManagement.OrganizationMemberships.Deactivate.Reply.Replace.Status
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
            status: WorkOSContracts3.UserManagement.OrganizationMemberships.Deactivate.Reply.Replace.Status,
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
            object: WorkOSContracts3.UserManagement.OrganizationMemberships.Deactivate.Reply.Replace.Object,
            id: String,
            userId: String,
            organizationId: String,
            status: WorkOSContracts3.UserManagement.OrganizationMemberships.Deactivate.Reply.Replace.Status,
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

extension WorkOSContracts3.UserManagement.OrganizationMemberships.Deactivate.Reply.Replace.Object {
    public var description: String { rawValue }
}

extension WorkOSContracts3.UserManagement.OrganizationMemberships.Deactivate.Reply.Replace.Status {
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

extension WorkOSContracts3.UserManagement.OrganizationMemberships.Deactivate.Reply.Replace {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationMembership = "organization_membership"
    }
}

extension WorkOSContracts3.UserManagement.OrganizationMemberships.Deactivate.Reply.Replace {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}
