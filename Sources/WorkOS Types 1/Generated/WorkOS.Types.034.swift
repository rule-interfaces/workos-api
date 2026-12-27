public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizationPermission: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.AuthorizationPermission.Object
        public var id: String
        public var slug: String
        public var name: String
        public var system: Bool
        public var resourceTypeSlug: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?

        public init(
            id: String,
            slug: String,
            name: String,
            system: Bool,
            resourceTypeSlug: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil
        ) {
            self.id = id
            self.slug = slug
            self.name = name
            self.system = system
            self.resourceTypeSlug = resourceTypeSlug
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.object = .permission
        }

        private init(
            object: WorkOS.AuthorizationPermission.Object,
            id: String,
            slug: String,
            name: String,
            system: Bool,
            resourceTypeSlug: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String?
        ) {
            self.object = object
            self.id = id
            self.slug = slug
            self.name = name
            self.system = system
            self.resourceTypeSlug = resourceTypeSlug
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
        }
    }
}

extension WorkOS.AuthorizationPermission.Object {
    public var description: String { rawValue }
}

extension WorkOS.AuthorizationPermission {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case permission
    }
}
