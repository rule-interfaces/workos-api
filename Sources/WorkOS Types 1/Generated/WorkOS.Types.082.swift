public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationApiKeyWithValue: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.OrganizationApiKeyWithValue.Object
        public var id: String
        public var owner: WorkOS.OrganizationApiKeyWithValue.Owner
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
            owner: WorkOS.OrganizationApiKeyWithValue.Owner,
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
            object: WorkOS.OrganizationApiKeyWithValue.Object,
            id: String,
            owner: WorkOS.OrganizationApiKeyWithValue.Owner,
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

extension WorkOS.OrganizationApiKeyWithValue.Object {
    public var description: String { rawValue }
}

extension WorkOS.OrganizationApiKeyWithValue.Owner.TypeValue {
    public var description: String { rawValue }
}

extension WorkOS.OrganizationApiKeyWithValue.Owner {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organization
    }
}

extension WorkOS.OrganizationApiKeyWithValue {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apiKey = "api_key"
    }
}

extension WorkOS.OrganizationApiKeyWithValue {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Owner: Hashable, Sendable, JSON.Coded {
        public let type: WorkOS.OrganizationApiKeyWithValue.Owner.TypeValue
        public var id: String

        public init(id: String) {
            self.id = id
            self.type = .organization
        }

        private init(type: WorkOS.OrganizationApiKeyWithValue.Owner.TypeValue, id: String) {
            self.type = type
            self.id = id
        }
    }
}
