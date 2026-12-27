public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts2.DataIntegrations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Organization: Organization.Interface, Sendable {
        public protocol Interface {
            func get(slug: String, _ query: WorkOSContracts2.DataIntegrations.Organization.Request.GetQuery) async throws(WorkOS.Failure) -> WorkOS.DataIntegration
            func update(
                slug: String,
                _ query: WorkOSContracts2.DataIntegrations.Organization.Request.UpdateQuery,
                _ request: WorkOSContracts2.DataIntegrations.Organization.Request.Update
            ) async throws(WorkOS.Failure) -> WorkOS.DataIntegration
            func delete(slug: String, _ query: WorkOSContracts2.DataIntegrations.Organization.Request.DeleteQuery) async throws(WorkOS.Failure)
        }
    }
}

extension WorkOSContracts2.DataIntegrations.Organization: HTTP.Interface {}

extension WorkOSContracts2.DataIntegrations.Organization.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "data-integrations"
        \.slug
        "organization"
        HTTP.Query.form(WorkOSContracts2.DataIntegrations.Organization.Request.GetQuery.self)
    }
}

extension WorkOSContracts2.DataIntegrations.Organization.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "data-integrations"
        \.slug
        "organization"
        HTTP.Query.form(WorkOSContracts2.DataIntegrations.Organization.Request.UpdateQuery.self)
        HTTP.Body.json(WorkOSContracts2.DataIntegrations.Organization.Request.Update.self)
    }
}

extension WorkOSContracts2.DataIntegrations.Organization.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "data-integrations"
        \.slug
        "organization"
        HTTP.Query.form(WorkOSContracts2.DataIntegrations.Organization.Request.DeleteQuery.self)
    }
}

extension WorkOSContracts2.DataIntegrations.Organization {
    public enum Request {}
}

extension WorkOSContracts2.DataIntegrations.Organization.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var organizationId: String?

        public init(organizationId: String? = nil) {
            self.organizationId = organizationId
        }
    }
}

extension WorkOSContracts2.DataIntegrations.Organization.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        public var organizationId: String?

        public init(organizationId: String? = nil) {
            self.organizationId = organizationId
        }
    }
}

extension WorkOSContracts2.DataIntegrations.Organization.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var enabled: Bool?
        public var scopes: [String]?
        public var credentials: WorkOS.DataIntegrationCredentialsInput?
        public var apiKey: WorkOS.ApiKeyInstallation?
        public var customProvider: WorkOS.UpdateCustomProviderDefinition?

        public init(
            description: String? = nil,
            enabled: Bool? = nil,
            scopes: [String]? = nil,
            credentials: WorkOS.DataIntegrationCredentialsInput? = nil,
            apiKey: WorkOS.ApiKeyInstallation? = nil,
            customProvider: WorkOS.UpdateCustomProviderDefinition? = nil
        ) {
            self.description = description
            self.enabled = enabled
            self.scopes = scopes
            self.credentials = credentials
            self.apiKey = apiKey
            self.customProvider = customProvider
        }
    }
}

extension WorkOSContracts2.DataIntegrations.Organization.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var organizationId: String?

        public init(organizationId: String? = nil) {
            self.organizationId = organizationId
        }
    }
}
