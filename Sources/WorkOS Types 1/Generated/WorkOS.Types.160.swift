public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserApiKey: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.UserApiKey.Object
        public var id: String
        public var owner: WorkOS.UserApiKey.Owner
        public var name: String
        public var obfuscatedValue: String
        public var permissions: [String]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var lastUsedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            owner: WorkOS.UserApiKey.Owner,
            name: String,
            obfuscatedValue: String,
            permissions: [String],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lastUsedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.owner = owner
            self.name = name
            self.obfuscatedValue = obfuscatedValue
            self.permissions = permissions
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.lastUsedAt = lastUsedAt
            self.expiresAt = expiresAt
            self.object = .apiKey
        }

        private init(
            object: WorkOS.UserApiKey.Object,
            id: String,
            owner: WorkOS.UserApiKey.Owner,
            name: String,
            obfuscatedValue: String,
            permissions: [String],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lastUsedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.object = object
            self.id = id
            self.owner = owner
            self.name = name
            self.obfuscatedValue = obfuscatedValue
            self.permissions = permissions
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.lastUsedAt = lastUsedAt
            self.expiresAt = expiresAt
        }
    }
}

extension WorkOS.UserApiKey.Object {
    public var description: String { rawValue }
}

extension WorkOS.UserApiKey.Owner.TypeValue {
    public var description: String { rawValue }
}

extension WorkOS.UserApiKey.Owner {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension WorkOS.UserApiKey {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apiKey = "api_key"
    }
}

extension WorkOS.UserApiKey {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Owner: Hashable, Sendable, JSON.Coded {
        public let type: WorkOS.UserApiKey.Owner.TypeValue
        public var id: String
        public var organizationId: String

        public init(id: String, organizationId: String) {
            self.id = id
            self.organizationId = organizationId
            self.type = .user
        }

        private init(type: WorkOS.UserApiKey.Owner.TypeValue, id: String, organizationId: String) {
            self.type = type
            self.id = id
            self.organizationId = organizationId
        }
    }
}
