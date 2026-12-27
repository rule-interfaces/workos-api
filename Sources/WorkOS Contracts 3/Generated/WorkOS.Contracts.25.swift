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

extension WorkOSContracts3.UserManagement.Users.EmailChange {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Confirm: Confirm.Interface, Sendable {
        public protocol Interface {
            func create(
                id: String,
                _ request: WorkOSContracts3.UserManagement.Users.EmailChange.Confirm.Request.Create
            ) async throws(WorkOS.Failure) -> WorkOSContracts3.UserManagement.Users.EmailChange.Confirm.Reply.Create
        }
    }
}

extension WorkOSContracts3.UserManagement.Users.EmailChange.Confirm: HTTP.Interface {}

extension WorkOSContracts3.UserManagement.Users.EmailChange.Confirm.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "user_management/users"
        \.id
        "email_change/confirm"
        HTTP.Body.json(WorkOSContracts3.UserManagement.Users.EmailChange.Confirm.Request.Create.self)
    }
}

extension WorkOSContracts3.UserManagement.Users.EmailChange.Confirm {
    public enum Request {}
}

extension WorkOSContracts3.UserManagement.Users.EmailChange.Confirm.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var code: String

        public init(code: String) {
            self.code = code
        }
    }
}

extension WorkOSContracts3.UserManagement.Users.EmailChange.Confirm {
    public enum Reply {}
}

extension WorkOSContracts3.UserManagement.Users.EmailChange.Confirm.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public let object: WorkOSContracts3.UserManagement.Users.EmailChange.Confirm.Reply.Create.Object
        public var user: WorkOSContracts3.UserManagement.Users.EmailChange.Confirm.Reply.Create.User

        public init(user: WorkOSContracts3.UserManagement.Users.EmailChange.Confirm.Reply.Create.User) {
            self.user = user
            self.object = .emailChangeConfirmation
        }

        private init(object: WorkOSContracts3.UserManagement.Users.EmailChange.Confirm.Reply.Create.Object, user: WorkOSContracts3.UserManagement.Users.EmailChange.Confirm.Reply.Create.User) {
            self.object = object
            self.user = user
        }
    }
}

extension WorkOSContracts3.UserManagement.Users.EmailChange.Confirm.Reply.Create.Object {
    public var description: String { rawValue }
}

extension WorkOSContracts3.UserManagement.Users.EmailChange.Confirm.Reply.Create.User.Object {
    public var description: String { rawValue }
}

extension WorkOSContracts3.UserManagement.Users.EmailChange.Confirm.Reply.Create.User {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension WorkOSContracts3.UserManagement.Users.EmailChange.Confirm.Reply.Create {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case emailChangeConfirmation = "email_change_confirmation"
    }
}

extension WorkOSContracts3.UserManagement.Users.EmailChange.Confirm.Reply.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public let object: WorkOSContracts3.UserManagement.Users.EmailChange.Confirm.Reply.Create.User.Object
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
            locale: String? = nil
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
            self.object = .user
        }

        private init(
            object: WorkOSContracts3.UserManagement.Users.EmailChange.Confirm.Reply.Create.User.Object,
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
            locale: String?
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
        }
    }
}
