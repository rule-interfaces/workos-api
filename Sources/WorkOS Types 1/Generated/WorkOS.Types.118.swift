public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.User.Object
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
            object: WorkOS.User.Object,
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

extension WorkOS.User.Object {
    public var description: String { rawValue }
}

extension WorkOS.User {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}
