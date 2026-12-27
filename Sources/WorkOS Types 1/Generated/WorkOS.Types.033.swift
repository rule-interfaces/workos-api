public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizationResource: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.AuthorizationResource.Object
        public var name: String
        public var organizationId: String
        public var id: String
        public var externalId: String
        public var resourceTypeSlug: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?
        public var parentResourceId: String?

        public init(
            name: String,
            organizationId: String,
            id: String,
            externalId: String,
            resourceTypeSlug: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil,
            parentResourceId: String? = nil
        ) {
            self.name = name
            self.organizationId = organizationId
            self.id = id
            self.externalId = externalId
            self.resourceTypeSlug = resourceTypeSlug
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.parentResourceId = parentResourceId
            self.object = .authorizationResource
        }

        private init(
            object: WorkOS.AuthorizationResource.Object,
            name: String,
            organizationId: String,
            id: String,
            externalId: String,
            resourceTypeSlug: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String?,
            parentResourceId: String?
        ) {
            self.object = object
            self.name = name
            self.organizationId = organizationId
            self.id = id
            self.externalId = externalId
            self.resourceTypeSlug = resourceTypeSlug
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.parentResourceId = parentResourceId
        }
    }
}

extension WorkOS.AuthorizationResource.Object {
    public var description: String { rawValue }
}

extension WorkOS.AuthorizationResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case authorizationResource = "authorization_resource"
    }
}
