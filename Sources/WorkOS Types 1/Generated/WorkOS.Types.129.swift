public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserApiKeyWithValue: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.UserApiKeyWithValue.Object
        public var id: String
        public var owner: WorkOS.UserApiKeyWithValue.Owner
        public var name: String
        public var obfuscatedValue: String
        public var permissions: [String]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var value: String
        public var lastUsedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            owner: WorkOS.UserApiKeyWithValue.Owner,
            name: String,
            obfuscatedValue: String,
            permissions: [String],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            value: String,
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
            self.value = value
            self.lastUsedAt = lastUsedAt
            self.expiresAt = expiresAt
            self.object = .apiKey
        }

        private init(
            object: WorkOS.UserApiKeyWithValue.Object,
            id: String,
            owner: WorkOS.UserApiKeyWithValue.Owner,
            name: String,
            obfuscatedValue: String,
            permissions: [String],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            value: String,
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
            self.value = value
            self.lastUsedAt = lastUsedAt
            self.expiresAt = expiresAt
        }
    }
}

extension WorkOS.UserApiKeyWithValue.Object {
    public var description: String { rawValue }
}

extension WorkOS.UserApiKeyWithValue.Owner.TypeValue {
    public var description: String { rawValue }
}

extension WorkOS.UserApiKeyWithValue.Owner {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension WorkOS.UserApiKeyWithValue {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apiKey = "api_key"
    }
}

extension WorkOS.UserApiKeyWithValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Owner: Hashable, Sendable, JSON.Coded {
        public let type: WorkOS.UserApiKeyWithValue.Owner.TypeValue
        public var id: String
        public var organizationId: String

        public init(id: String, organizationId: String) {
            self.id = id
            self.organizationId = organizationId
            self.type = .user
        }

        private init(type: WorkOS.UserApiKeyWithValue.Owner.TypeValue, id: String, organizationId: String) {
            self.type = type
            self.id = id
            self.organizationId = organizationId
        }
    }
}
