public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NewConnectApplicationSecret: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.NewConnectApplicationSecret.Object
        public var id: String
        public var secretHint: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var secret: String
        public var lastUsedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            secretHint: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            secret: String,
            lastUsedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.secretHint = secretHint
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.secret = secret
            self.lastUsedAt = lastUsedAt
            self.object = .connectApplicationSecret
        }

        private init(
            object: WorkOS.NewConnectApplicationSecret.Object,
            id: String,
            secretHint: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            secret: String,
            lastUsedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.object = object
            self.id = id
            self.secretHint = secretHint
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.secret = secret
            self.lastUsedAt = lastUsedAt
        }
    }
}

extension WorkOS.NewConnectApplicationSecret.Object {
    public var description: String { rawValue }
}

extension WorkOS.NewConnectApplicationSecret {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connectApplicationSecret = "connect_application_secret"
    }
}
