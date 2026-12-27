public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts2.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DataIntegrationConfigurations: DataIntegrationConfigurations.Interface, Sendable {
        public protocol Interface {
            func list(
                id: String,
                _ query: WorkOSContracts2.Organizations.DataIntegrationConfigurations.Request.ListQuery
            ) async throws(WorkOS.Failure) -> WorkOS.DataIntegrationConfigurationListResponse
            func replace(
                id: String,
                slug: String,
                _ query: WorkOSContracts2.Organizations.DataIntegrationConfigurations.Request.ReplaceQuery,
                _ request: WorkOSContracts2.Organizations.DataIntegrationConfigurations.Request.Replace
            ) async throws(WorkOS.Failure) -> WorkOS.DataIntegrationConfigurationResponse
        }
    }
}

extension WorkOSContracts2.Organizations.DataIntegrationConfigurations: HTTP.Interface {}

extension WorkOSContracts2.Organizations.DataIntegrationConfigurations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("organizations/external_id/{}")
        "organizations"
        \.id
        "data_integration_configurations"
        HTTP.Query.form(WorkOSContracts2.Organizations.DataIntegrationConfigurations.Request.ListQuery.self)
    }
}

extension WorkOSContracts2.Organizations.DataIntegrationConfigurations.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "organizations"
        \.id
        "data_integration_configurations"
        \.slug
        HTTP.Query.form(WorkOSContracts2.Organizations.DataIntegrationConfigurations.Request.ReplaceQuery.self)
        HTTP.Body.json(WorkOSContracts2.Organizations.DataIntegrationConfigurations.Request.Replace.self)
    }
}

extension WorkOSContracts2.Organizations.DataIntegrationConfigurations {
    public enum Request {}
}

extension WorkOSContracts2.Organizations.DataIntegrationConfigurations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var ownership: WorkOSContracts2.Organizations.DataIntegrationConfigurations.Request.ListQuery.Ownership?

        public init(ownership: WorkOSContracts2.Organizations.DataIntegrationConfigurations.Request.ListQuery.Ownership? = nil) {
            self.ownership = ownership
        }
    }
}

extension WorkOSContracts2.Organizations.DataIntegrationConfigurations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var ownership: WorkOSContracts2.Organizations.DataIntegrationConfigurations.Request.ReplaceQuery.Ownership?

        public init(ownership: WorkOSContracts2.Organizations.DataIntegrationConfigurations.Request.ReplaceQuery.Ownership? = nil) {
            self.ownership = ownership
        }
    }
}

extension WorkOSContracts2.Organizations.DataIntegrationConfigurations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var scopes: [String]?
        public var clientId: String?
        public var clientSecret: String?
        public var config: [String: String]?

        public init(enabled: Bool? = nil, scopes: [String]? = nil, clientId: String? = nil, clientSecret: String? = nil, config: [String: String]? = nil) {
            self.enabled = enabled
            self.scopes = scopes
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.config = config
        }
    }
}

extension WorkOSContracts2.Organizations.DataIntegrationConfigurations.Request.ListQuery.Ownership {
    public var description: String { rawValue }
}

extension WorkOSContracts2.Organizations.DataIntegrationConfigurations.Request.ListQuery {
    public enum Ownership: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case user
        case organization
    }
}

extension WorkOSContracts2.Organizations.DataIntegrationConfigurations.Request.ReplaceQuery.Ownership {
    public var description: String { rawValue }
}

extension WorkOSContracts2.Organizations.DataIntegrationConfigurations.Request.ReplaceQuery {
    public enum Ownership: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case user
        case organization
    }
}
