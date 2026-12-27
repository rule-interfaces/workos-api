public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PasswordReset: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.PasswordReset.Object
        public var id: String
        public var userId: String
        public var email: String
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var passwordResetToken: String
        public var passwordResetUrl: String

        public init(
            id: String,
            userId: String,
            email: String,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            passwordResetToken: String,
            passwordResetUrl: String
        ) {
            self.id = id
            self.userId = userId
            self.email = email
            self.expiresAt = expiresAt
            self.createdAt = createdAt
            self.passwordResetToken = passwordResetToken
            self.passwordResetUrl = passwordResetUrl
            self.object = .passwordReset
        }

        private init(
            object: WorkOS.PasswordReset.Object,
            id: String,
            userId: String,
            email: String,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            passwordResetToken: String,
            passwordResetUrl: String
        ) {
            self.object = object
            self.id = id
            self.userId = userId
            self.email = email
            self.expiresAt = expiresAt
            self.createdAt = createdAt
            self.passwordResetToken = passwordResetToken
            self.passwordResetUrl = passwordResetUrl
        }
    }
}

extension WorkOS.PasswordReset.Object {
    public var description: String { rawValue }
}

extension WorkOS.PasswordReset {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case passwordReset = "password_reset"
    }
}
