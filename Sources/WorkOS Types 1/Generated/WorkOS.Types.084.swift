public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataIntegrationConfigurationResponse: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.DataIntegrationConfigurationResponse.Object
        public var id: String
        public var organizationId: String
        public var slug: String
        public var name: String
        public var enabled: Bool
        public var config: [String: String]
        public var createdAt: String
        public var updatedAt: String
        public var scopes: [String]?
        public var credentials: WorkOS.DataIntegrationCredentials?

        public init(
            id: String,
            organizationId: String,
            slug: String,
            name: String,
            enabled: Bool,
            config: [String: String],
            createdAt: String,
            updatedAt: String,
            scopes: [String]? = nil,
            credentials: WorkOS.DataIntegrationCredentials? = nil
        ) {
            self.id = id
            self.organizationId = organizationId
            self.slug = slug
            self.name = name
            self.enabled = enabled
            self.config = config
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.scopes = scopes
            self.credentials = credentials
            self.object = .dataIntegrationConfiguration
        }

        private init(
            object: WorkOS.DataIntegrationConfigurationResponse.Object,
            id: String,
            organizationId: String,
            slug: String,
            name: String,
            enabled: Bool,
            config: [String: String],
            createdAt: String,
            updatedAt: String,
            scopes: [String]?,
            credentials: WorkOS.DataIntegrationCredentials?
        ) {
            self.object = object
            self.id = id
            self.organizationId = organizationId
            self.slug = slug
            self.name = name
            self.enabled = enabled
            self.config = config
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.scopes = scopes
            self.credentials = credentials
        }
    }
}

extension WorkOS.DataIntegrationConfigurationResponse.Object {
    public var description: String { rawValue }
}

extension WorkOS.DataIntegrationConfigurationResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dataIntegrationConfiguration = "data_integration_configuration"
    }
}
