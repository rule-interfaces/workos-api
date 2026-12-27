public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserOrganizationMembership: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.UserOrganizationMembership.Object
        public var id: String
        public var userId: String
        public var organizationId: String
        public var status: WorkOS.UserOrganizationMembership.Status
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
            status: WorkOS.UserOrganizationMembership.Status,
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
            object: WorkOS.UserOrganizationMembership.Object,
            id: String,
            userId: String,
            organizationId: String,
            status: WorkOS.UserOrganizationMembership.Status,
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

extension WorkOS.UserOrganizationMembership.Object {
    public var description: String { rawValue }
}

extension WorkOS.UserOrganizationMembership.Status {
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

extension WorkOS.UserOrganizationMembership {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationMembership = "organization_membership"
    }
}

extension WorkOS.UserOrganizationMembership {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}
