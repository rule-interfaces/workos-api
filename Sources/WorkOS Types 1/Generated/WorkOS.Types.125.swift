public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailChange: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.EmailChange.Object
        public var user: WorkOS.User
        public var newEmail: String
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(user: WorkOS.User, newEmail: String, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.user = user
            self.newEmail = newEmail
            self.expiresAt = expiresAt
            self.createdAt = createdAt
            self.object = .emailChange
        }

        private init(
            object: WorkOS.EmailChange.Object,
            user: WorkOS.User,
            newEmail: String,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.object = object
            self.user = user
            self.newEmail = newEmail
            self.expiresAt = expiresAt
            self.createdAt = createdAt
        }
    }
}

extension WorkOS.EmailChange.Object {
    public var description: String { rawValue }
}

extension WorkOS.EmailChange {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case emailChange = "email_change"
    }
}
