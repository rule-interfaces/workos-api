public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts1.Authorization.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Resources: Resources.Interface, Sendable {
        public protocol Interface {
            var organizationMemberships: WorkOSContracts1.Authorization.Organizations.Resources.OrganizationMemberships { get }
            var roleAssignments: WorkOSContracts1.Authorization.Organizations.Resources.RoleAssignments { get }
            func get(id: String, resourceTypeSlug: String, externalId: String) async throws(WorkOS.Failure) -> WorkOS.AuthorizationResource
            func update(
                id: String,
                resourceTypeSlug: String,
                externalId: String,
                _ request: WorkOSContracts1.Authorization.Organizations.Resources.Request.Update
            ) async throws(WorkOS.Failure) -> WorkOSContracts1.Authorization.Organizations.Resources.Reply.Update
            func delete(id: String, resourceTypeSlug: String, externalId: String, _ query: WorkOSContracts1.Authorization.Organizations.Resources.Request.DeleteQuery) async throws(WorkOS.Failure)
        }
    }
}

extension WorkOSContracts1.Authorization.Organizations.Resources: HTTP.Interface {}

extension WorkOSContracts1.Authorization.Organizations.Resources.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "authorization/organizations"
        \.id
        "resources"
        \.resourceTypeSlug
        \.externalId
    }
}

extension WorkOSContracts1.Authorization.Organizations.Resources.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "authorization/organizations"
        \.id
        "resources"
        \.resourceTypeSlug
        \.externalId
        HTTP.Body.json(WorkOSContracts1.Authorization.Organizations.Resources.Request.Update.self)
    }
}

extension WorkOSContracts1.Authorization.Organizations.Resources.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "authorization/organizations"
        \.id
        "resources"
        \.resourceTypeSlug
        \.externalId
        HTTP.Query.form(WorkOSContracts1.Authorization.Organizations.Resources.Request.DeleteQuery.self)
    }
}

extension WorkOSContracts1.Authorization.Organizations.Resources {
    public enum Request {}
}

extension WorkOSContracts1.Authorization.Organizations.Resources.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?
        public var parentResourceId: String?
        public var parentResourceExternalId: String?
        public var parentResourceTypeSlug: String?

        public init(name: String? = nil, description: String? = nil, parentResourceId: String? = nil, parentResourceExternalId: String? = nil, parentResourceTypeSlug: String? = nil) {
            self.name = name
            self.description = description
            self.parentResourceId = parentResourceId
            self.parentResourceExternalId = parentResourceExternalId
            self.parentResourceTypeSlug = parentResourceTypeSlug
        }
    }
}

extension WorkOSContracts1.Authorization.Organizations.Resources.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var cascadeDelete: Bool?

        public init(cascadeDelete: Bool? = nil) {
            self.cascadeDelete = cascadeDelete
        }
    }
}

extension WorkOSContracts1.Authorization.Organizations.Resources {
    public enum Reply {}
}

extension WorkOSContracts1.Authorization.Organizations.Resources.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public let object: WorkOSContracts1.Authorization.Organizations.Resources.Reply.Update.Object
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
            object: WorkOSContracts1.Authorization.Organizations.Resources.Reply.Update.Object,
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

extension WorkOSContracts1.Authorization.Organizations.Resources.Reply.Update.Object {
    public var description: String { rawValue }
}

extension WorkOSContracts1.Authorization.Organizations.Resources.Reply.Update {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case authorizationResource = "authorization_resource"
    }
}
