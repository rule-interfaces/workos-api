public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiKey: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.ApiKey.Object
        public var id: String
        public var owner: WorkOS.ApiKey.Owner
        public var name: String
        public var obfuscatedValue: String
        public var permissions: [String]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var lastUsedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            owner: WorkOS.ApiKey.Owner,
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
            object: WorkOS.ApiKey.Object,
            id: String,
            owner: WorkOS.ApiKey.Owner,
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

extension WorkOS.ApiKey.Object {
    public var description: String { rawValue }
}

extension WorkOS.ApiKey.Owner.Organization.TypeValue {
    public var description: String { rawValue }
}

extension WorkOS.ApiKey.Owner.Organization {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organization
    }
}

extension WorkOS.ApiKey.Owner.User.TypeValue {
    public var description: String { rawValue }
}

extension WorkOS.ApiKey.Owner.User {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension WorkOS.ApiKey.Owner {
    public static var coder: WorkOS.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("user") { return .user(try WorkOS.ApiKey.Owner.User.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("organization") { return .organization(try WorkOS.ApiKey.Owner.Organization.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .organization(let value): try WorkOS.ApiKey.Owner.Organization.coder.json(value)
                case .user(let value): try WorkOS.ApiKey.Owner.User.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension WorkOS.ApiKey.Owner {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Organization: Hashable, Sendable, JSON.Coded {
        public let type: WorkOS.ApiKey.Owner.Organization.TypeValue
        public var id: String

        public init(id: String) {
            self.id = id
            self.type = .organization
        }

        private init(type: WorkOS.ApiKey.Owner.Organization.TypeValue, id: String) {
            self.type = type
            self.id = id
        }
    }
}

extension WorkOS.ApiKey.Owner {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public let type: WorkOS.ApiKey.Owner.User.TypeValue
        public var id: String
        public var organizationId: String

        public init(id: String, organizationId: String) {
            self.id = id
            self.organizationId = organizationId
            self.type = .user
        }

        private init(type: WorkOS.ApiKey.Owner.User.TypeValue, id: String, organizationId: String) {
            self.type = type
            self.id = id
            self.organizationId = organizationId
        }
    }
}

extension WorkOS.ApiKey {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apiKey = "api_key"
    }
}

extension WorkOS.ApiKey {
    public enum Owner: Hashable, Sendable, JSON.Coded {
        indirect case organization(WorkOS.ApiKey.Owner.Organization)
        indirect case user(WorkOS.ApiKey.Owner.User)
        case other(JSON)
    }
}
