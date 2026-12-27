public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Flag: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Flag.Object
        public var id: String
        public var slug: String
        public var name: String
        public var tags: [String]
        public var enabled: Bool
        public var defaultValue: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?
        public var owner: WorkOS.Flag.Owner?

        public init(
            id: String,
            slug: String,
            name: String,
            tags: [String],
            enabled: Bool,
            defaultValue: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil,
            owner: WorkOS.Flag.Owner? = nil
        ) {
            self.id = id
            self.slug = slug
            self.name = name
            self.tags = tags
            self.enabled = enabled
            self.defaultValue = defaultValue
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.owner = owner
            self.object = .featureFlag
        }

        private init(
            object: WorkOS.Flag.Object,
            id: String,
            slug: String,
            name: String,
            tags: [String],
            enabled: Bool,
            defaultValue: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String?,
            owner: WorkOS.Flag.Owner?
        ) {
            self.object = object
            self.id = id
            self.slug = slug
            self.name = name
            self.tags = tags
            self.enabled = enabled
            self.defaultValue = defaultValue
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.owner = owner
        }
    }
}

extension WorkOS.Flag.Object {
    public var description: String { rawValue }
}

extension WorkOS.Flag {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case featureFlag = "feature_flag"
    }
}

extension WorkOS.Flag {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Owner: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var firstName: String?
        public var lastName: String?

        public init(email: String, firstName: String? = nil, lastName: String? = nil) {
            self.email = email
            self.firstName = firstName
            self.lastName = lastName
        }
    }
}
