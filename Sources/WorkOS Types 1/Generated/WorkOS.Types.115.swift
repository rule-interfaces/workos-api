public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogoutUri: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.LogoutUri.Object
        public var id: String
        public var uri: String
        public var `default`: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(id: String, uri: String, default: Bool, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.id = id
            self.uri = uri
            self.`default` = `default`
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.object = .logoutUri
        }

        private init(
            object: WorkOS.LogoutUri.Object,
            id: String,
            uri: String,
            default: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.object = object
            self.id = id
            self.uri = uri
            self.`default` = `default`
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension WorkOS.LogoutUri.Object {
    public var description: String { rawValue }
}

extension WorkOS.LogoutUri {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case logoutUri = "logout_uri"
    }
}
