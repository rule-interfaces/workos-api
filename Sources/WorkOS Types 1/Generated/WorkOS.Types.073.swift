public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DirectoryUserWithGroups: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.DirectoryUserWithGroups.Object
        public var id: String
        public var directoryId: String
        public var organizationId: String
        public var idpId: String
        public var state: WorkOS.DirectoryUserWithGroups.State
        public var rawAttributes: JSON
        public var customAttributes: JSON
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var groups: [WorkOS.DirectoryGroup]
        public var email: String?
        public var firstName: String?
        public var lastName: String?
        public var name: String?
        public var emails: [WorkOS.DirectoryUserWithGroups.Emails]?
        public var jobTitle: String?
        public var username: String?
        public var role: WorkOS.SlimRole?
        public var roles: [WorkOS.SlimRole]?

        public init(
            id: String,
            directoryId: String,
            organizationId: String,
            idpId: String,
            state: WorkOS.DirectoryUserWithGroups.State,
            rawAttributes: JSON,
            customAttributes: JSON,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            groups: [WorkOS.DirectoryGroup],
            email: String? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            name: String? = nil,
            emails: [WorkOS.DirectoryUserWithGroups.Emails]? = nil,
            jobTitle: String? = nil,
            username: String? = nil,
            role: WorkOS.SlimRole? = nil,
            roles: [WorkOS.SlimRole]? = nil
        ) {
            self.id = id
            self.directoryId = directoryId
            self.organizationId = organizationId
            self.idpId = idpId
            self.state = state
            self.rawAttributes = rawAttributes
            self.customAttributes = customAttributes
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.groups = groups
            self.email = email
            self.firstName = firstName
            self.lastName = lastName
            self.name = name
            self.emails = emails
            self.jobTitle = jobTitle
            self.username = username
            self.role = role
            self.roles = roles
            self.object = .directoryUser
        }

        private init(
            object: WorkOS.DirectoryUserWithGroups.Object,
            id: String,
            directoryId: String,
            organizationId: String,
            idpId: String,
            state: WorkOS.DirectoryUserWithGroups.State,
            rawAttributes: JSON,
            customAttributes: JSON,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            groups: [WorkOS.DirectoryGroup],
            email: String?,
            firstName: String?,
            lastName: String?,
            name: String?,
            emails: [WorkOS.DirectoryUserWithGroups.Emails]?,
            jobTitle: String?,
            username: String?,
            role: WorkOS.SlimRole?,
            roles: [WorkOS.SlimRole]?
        ) {
            self.object = object
            self.id = id
            self.directoryId = directoryId
            self.organizationId = organizationId
            self.idpId = idpId
            self.state = state
            self.rawAttributes = rawAttributes
            self.customAttributes = customAttributes
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.groups = groups
            self.email = email
            self.firstName = firstName
            self.lastName = lastName
            self.name = name
            self.emails = emails
            self.jobTitle = jobTitle
            self.username = username
            self.role = role
            self.roles = roles
        }
    }
}

extension WorkOS.DirectoryUserWithGroups.Object {
    public var description: String { rawValue }
}

extension WorkOS.DirectoryUserWithGroups.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "suspended": .suspended
            case "inactive": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .suspended: "suspended"
        case .inactive: "inactive"
        case .other(let value): value
        }
    }
}

extension WorkOS.DirectoryUserWithGroups {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case directoryUser = "directory_user"
    }
}

extension WorkOS.DirectoryUserWithGroups {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Emails: Hashable, Sendable, JSON.Coded {
        public var primary: Bool?
        public var type: String?
        public var value: String?

        public init(primary: Bool? = nil, type: String? = nil, value: String? = nil) {
            self.primary = primary
            self.type = type
            self.value = value
        }
    }
}

extension WorkOS.DirectoryUserWithGroups {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case suspended
        case inactive
        case other(String)
    }
}
