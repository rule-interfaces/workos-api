public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserOrganizationMembershipBaseWithUser: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.UserOrganizationMembershipBaseWithUser.Object
        public var id: String
        public var userId: String
        public var organizationId: String
        public var status: WorkOS.UserOrganizationMembershipBaseWithUser.Status
        public var directoryManaged: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var user: WorkOS.User
        public var organizationName: String?
        public var customAttributes: JSON?

        public init(
            id: String,
            userId: String,
            organizationId: String,
            status: WorkOS.UserOrganizationMembershipBaseWithUser.Status,
            directoryManaged: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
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
            self.user = user
            self.organizationName = organizationName
            self.customAttributes = customAttributes
            self.object = .organizationMembership
        }

        private init(
            object: WorkOS.UserOrganizationMembershipBaseWithUser.Object,
            id: String,
            userId: String,
            organizationId: String,
            status: WorkOS.UserOrganizationMembershipBaseWithUser.Status,
            directoryManaged: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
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
            self.user = user
            self.organizationName = organizationName
            self.customAttributes = customAttributes
        }
    }
}

extension WorkOS.UserOrganizationMembershipBaseWithUser.Object {
    public var description: String { rawValue }
}

extension WorkOS.UserOrganizationMembershipBaseWithUser.Status {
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

extension WorkOS.UserOrganizationMembershipBaseWithUser {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationMembership = "organization_membership"
    }
}

extension WorkOS.UserOrganizationMembershipBaseWithUser {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}
