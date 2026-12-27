public import Coder
public import Email
import Email_Form
import Email_JSON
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
    public struct Users: Users.Interface, Sendable {
        public protocol Interface {
            var externalId: WorkOSContracts3.UserManagement.Users.ExternalId { get }
            var identities: WorkOSContracts3.UserManagement.Users.Identities { get }
            var emailChange: WorkOSContracts3.UserManagement.Users.EmailChange { get }
            var emailVerification: WorkOSContracts3.UserManagement.Users.EmailVerification { get }
            var sessions: WorkOSContracts3.UserManagement.Users.Sessions { get }
            var apiKeys: WorkOSContracts3.UserManagement.Users.ApiKeys { get }
            var featureFlags: WorkOSContracts3.UserManagement.Users.FeatureFlags { get }
            var authorizedApplications: WorkOSContracts3.UserManagement.Users.AuthorizedApplications { get }
            var connectedAccounts: WorkOSContracts3.UserManagement.Users.ConnectedAccounts { get }
            var dataProviders: WorkOSContracts3.UserManagement.Users.DataProviders { get }
            var pendingAuths: WorkOSContracts3.UserManagement.Users.PendingAuths { get }
            var authFactors: WorkOSContracts3.UserManagement.Users.AuthFactors { get }
            func list(_ query: WorkOSContracts3.UserManagement.Users.Request.ListQuery) async throws(WorkOS.Failure) -> WorkOS.UserList
            func create(_ request: WorkOSContracts3.UserManagement.Users.Request.Create) async throws(WorkOS.Failure) -> WorkOSContracts3.UserManagement.Users.Reply.Create
            func get(id: String) async throws(WorkOS.Failure) -> WorkOS.User
            func update(id: String, _ request: WorkOSContracts3.UserManagement.Users.Request.Update) async throws(WorkOS.Failure) -> WorkOS.User
            func delete(id: String) async throws(WorkOS.Failure)
        }
    }
}

extension WorkOSContracts3.UserManagement.Users: HTTP.Interface {}

extension WorkOSContracts3.UserManagement.Users.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "user_management/users"
        HTTP.Query.form(WorkOSContracts3.UserManagement.Users.Request.ListQuery.self)
    }
}

extension WorkOSContracts3.UserManagement.Users.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "user_management/users"
        HTTP.Body.json(WorkOSContracts3.UserManagement.Users.Request.Create.self)
    }
}

extension WorkOSContracts3.UserManagement.Users.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "user_management/users"
        \.id
    }
}

extension WorkOSContracts3.UserManagement.Users.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "user_management/users"
        \.id
        HTTP.Body.json(WorkOSContracts3.UserManagement.Users.Request.Update.self)
    }
}

extension WorkOSContracts3.UserManagement.Users.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "user_management/users"
        \.id
    }
}

extension WorkOSContracts3.UserManagement.Users {
    public enum Request {}
}

extension WorkOSContracts3.UserManagement.Users.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var before: String?
        public var after: String?
        public var limit: Int64?
        public var order: WorkOSContracts3.UserManagement.Users.Request.ListQuery.Order?
        public var organization: String?
        public var organizationId: String?
        public var email: String?

        public init(
            before: String? = nil,
            after: String? = nil,
            limit: Int64? = nil,
            order: WorkOSContracts3.UserManagement.Users.Request.ListQuery.Order? = nil,
            organization: String? = nil,
            organizationId: String? = nil,
            email: String? = nil
        ) {
            self.before = before
            self.after = after
            self.limit = limit
            self.order = order
            self.organization = organization
            self.organizationId = organizationId
            self.email = email
        }
    }
}

extension WorkOSContracts3.UserManagement.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var firstName: String?
        public var lastName: String?
        public var name: String?
        public var emailVerified: Bool?
        public var metadata: [String: String]?
        public var externalId: String?
        public var ipAddress: String?
        public var userAgent: String?
        public var signalsId: String?
        public var password: String?
        public var passwordHash: String?
        public var passwordHashType: WorkOSContracts3.UserManagement.Users.Request.Create.PasswordHashType?
        public var passwordSaltPosition: WorkOSContracts3.UserManagement.Users.Request.Create.PasswordSaltPosition?

        public init(
            email: Coder::Coder.Text<Email::Email.Address>,
            firstName: String? = nil,
            lastName: String? = nil,
            name: String? = nil,
            emailVerified: Bool? = nil,
            metadata: [String: String]? = nil,
            externalId: String? = nil,
            ipAddress: String? = nil,
            userAgent: String? = nil,
            signalsId: String? = nil,
            password: String? = nil,
            passwordHash: String? = nil,
            passwordHashType: WorkOSContracts3.UserManagement.Users.Request.Create.PasswordHashType? = nil,
            passwordSaltPosition: WorkOSContracts3.UserManagement.Users.Request.Create.PasswordSaltPosition? = nil
        ) {
            self.email = email
            self.firstName = firstName
            self.lastName = lastName
            self.name = name
            self.emailVerified = emailVerified
            self.metadata = metadata
            self.externalId = externalId
            self.ipAddress = ipAddress
            self.userAgent = userAgent
            self.signalsId = signalsId
            self.password = password
            self.passwordHash = passwordHash
            self.passwordHashType = passwordHashType
            self.passwordSaltPosition = passwordSaltPosition
        }
    }
}

extension WorkOSContracts3.UserManagement.Users.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>?
        public var firstName: String?
        public var lastName: String?
        public var name: String?
        public var emailVerified: Bool?
        public var metadata: [String: String]?
        public var externalId: String?
        public var locale: String?
        public var password: String?
        public var passwordHash: String?
        public var passwordHashType: WorkOSContracts3.UserManagement.Users.Request.Update.PasswordHashType?
        public var passwordSaltPosition: WorkOSContracts3.UserManagement.Users.Request.Update.PasswordSaltPosition?

        public init(
            email: Coder::Coder.Text<Email::Email.Address>? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            name: String? = nil,
            emailVerified: Bool? = nil,
            metadata: [String: String]? = nil,
            externalId: String? = nil,
            locale: String? = nil,
            password: String? = nil,
            passwordHash: String? = nil,
            passwordHashType: WorkOSContracts3.UserManagement.Users.Request.Update.PasswordHashType? = nil,
            passwordSaltPosition: WorkOSContracts3.UserManagement.Users.Request.Update.PasswordSaltPosition? = nil
        ) {
            self.email = email
            self.firstName = firstName
            self.lastName = lastName
            self.name = name
            self.emailVerified = emailVerified
            self.metadata = metadata
            self.externalId = externalId
            self.locale = locale
            self.password = password
            self.passwordHash = passwordHash
            self.passwordHashType = passwordHashType
            self.passwordSaltPosition = passwordSaltPosition
        }
    }
}

extension WorkOSContracts3.UserManagement.Users {
    public enum Reply {}
}

extension WorkOSContracts3.UserManagement.Users.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public let object: WorkOSContracts3.UserManagement.Users.Reply.Create.Object
        public var id: String
        public var email: String
        public var emailVerified: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var firstName: String?
        public var lastName: String?
        public var name: String?
        public var profilePictureUrl: String?
        public var externalId: String?
        public var metadata: [String: String]?
        public var lastSignInAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var locale: String?
        public var radarAuthAttemptId: String?

        public init(
            id: String,
            email: String,
            emailVerified: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            firstName: String? = nil,
            lastName: String? = nil,
            name: String? = nil,
            profilePictureUrl: String? = nil,
            externalId: String? = nil,
            metadata: [String: String]? = nil,
            lastSignInAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            locale: String? = nil,
            radarAuthAttemptId: String? = nil
        ) {
            self.id = id
            self.email = email
            self.emailVerified = emailVerified
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.firstName = firstName
            self.lastName = lastName
            self.name = name
            self.profilePictureUrl = profilePictureUrl
            self.externalId = externalId
            self.metadata = metadata
            self.lastSignInAt = lastSignInAt
            self.locale = locale
            self.radarAuthAttemptId = radarAuthAttemptId
            self.object = .user
        }

        private init(
            object: WorkOSContracts3.UserManagement.Users.Reply.Create.Object,
            id: String,
            email: String,
            emailVerified: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            firstName: String?,
            lastName: String?,
            name: String?,
            profilePictureUrl: String?,
            externalId: String?,
            metadata: [String: String]?,
            lastSignInAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            locale: String?,
            radarAuthAttemptId: String?
        ) {
            self.object = object
            self.id = id
            self.email = email
            self.emailVerified = emailVerified
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.firstName = firstName
            self.lastName = lastName
            self.name = name
            self.profilePictureUrl = profilePictureUrl
            self.externalId = externalId
            self.metadata = metadata
            self.lastSignInAt = lastSignInAt
            self.locale = locale
            self.radarAuthAttemptId = radarAuthAttemptId
        }
    }
}

extension WorkOSContracts3.UserManagement.Users.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension WorkOSContracts3.UserManagement.Users.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case normal
        case desc
        case asc
    }
}

extension WorkOSContracts3.UserManagement.Users.Request.Create.PasswordHashType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bcrypt": .bcrypt
            case "firebase-scrypt": .firebaseScrypt
            case "ssha": .ssha
            case "ssha256": .ssha256
            case "scrypt": .scrypt
            case "pbkdf2": .pbkdf2
            case "argon2": .argon2
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bcrypt: "bcrypt"
        case .firebaseScrypt: "firebase-scrypt"
        case .ssha: "ssha"
        case .ssha256: "ssha256"
        case .scrypt: "scrypt"
        case .pbkdf2: "pbkdf2"
        case .argon2: "argon2"
        case .other(let value): value
        }
    }
}

extension WorkOSContracts3.UserManagement.Users.Request.Create.PasswordSaltPosition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "prefix": .prefix
            case "suffix": .suffix
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .prefix: "prefix"
        case .suffix: "suffix"
        case .other(let value): value
        }
    }
}

extension WorkOSContracts3.UserManagement.Users.Request.Create {
    public enum PasswordHashType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bcrypt
        case firebaseScrypt
        case ssha
        case ssha256
        case scrypt
        case pbkdf2
        case argon2
        case other(String)
    }
}

extension WorkOSContracts3.UserManagement.Users.Request.Create {
    public enum PasswordSaltPosition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prefix
        case suffix
        case other(String)
    }
}

extension WorkOSContracts3.UserManagement.Users.Reply.Create.Object {
    public var description: String { rawValue }
}

extension WorkOSContracts3.UserManagement.Users.Reply.Create {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension WorkOSContracts3.UserManagement.Users.Request.Update.PasswordHashType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bcrypt": .bcrypt
            case "firebase-scrypt": .firebaseScrypt
            case "ssha": .ssha
            case "ssha256": .ssha256
            case "scrypt": .scrypt
            case "pbkdf2": .pbkdf2
            case "argon2": .argon2
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .bcrypt: "bcrypt"
        case .firebaseScrypt: "firebase-scrypt"
        case .ssha: "ssha"
        case .ssha256: "ssha256"
        case .scrypt: "scrypt"
        case .pbkdf2: "pbkdf2"
        case .argon2: "argon2"
        case .other(let value): value
        }
    }
}

extension WorkOSContracts3.UserManagement.Users.Request.Update.PasswordSaltPosition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "prefix": .prefix
            case "suffix": .suffix
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .prefix: "prefix"
        case .suffix: "suffix"
        case .other(let value): value
        }
    }
}

extension WorkOSContracts3.UserManagement.Users.Request.Update {
    public enum PasswordHashType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case bcrypt
        case firebaseScrypt
        case ssha
        case ssha256
        case scrypt
        case pbkdf2
        case argon2
        case other(String)
    }
}

extension WorkOSContracts3.UserManagement.Users.Request.Update {
    public enum PasswordSaltPosition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case prefix
        case suffix
        case other(String)
    }
}
