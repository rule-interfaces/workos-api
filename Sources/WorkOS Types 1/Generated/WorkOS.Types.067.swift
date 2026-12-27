public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DirectoryUser: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.DirectoryUser.Object
        public var id: String
        public var directoryId: String
        public var organizationId: String
        public var idpId: String
        public var state: WorkOS.DirectoryUser.State
        public var rawAttributes: JSON
        public var customAttributes: JSON
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var email: String?
        public var firstName: String?
        public var lastName: String?
        public var name: String?
        public var emails: [WorkOS.DirectoryUser.Emails]?
        public var jobTitle: String?
        public var username: String?
        public var role: WorkOS.SlimRole?
        public var roles: [WorkOS.SlimRole]?

        public init(
            id: String,
            directoryId: String,
            organizationId: String,
            idpId: String,
            state: WorkOS.DirectoryUser.State,
            rawAttributes: JSON,
            customAttributes: JSON,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            email: String? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            name: String? = nil,
            emails: [WorkOS.DirectoryUser.Emails]? = nil,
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
            object: WorkOS.DirectoryUser.Object,
            id: String,
            directoryId: String,
            organizationId: String,
            idpId: String,
            state: WorkOS.DirectoryUser.State,
            rawAttributes: JSON,
            customAttributes: JSON,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            email: String?,
            firstName: String?,
            lastName: String?,
            name: String?,
            emails: [WorkOS.DirectoryUser.Emails]?,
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

extension WorkOS.DirectoryUser.Object {
    public var description: String { rawValue }
}

extension WorkOS.DirectoryUser.State {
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

extension WorkOS.DirectoryUser {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case directoryUser = "directory_user"
    }
}

extension WorkOS.DirectoryUser {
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

extension WorkOS.DirectoryUser {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case suspended
        case inactive
        case other(String)
    }
}
