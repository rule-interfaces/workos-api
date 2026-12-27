public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataIntegrationCredentials: Hashable, Sendable, JSON.Coded {
        public var credentialsType: WorkOS.DataIntegrationCredentials.CredentialsType
        public var hasCredentials: Bool
        public var redirectUri: String
        public var clientId: String?
        public var clientSecretLastFour: String?

        public init(credentialsType: WorkOS.DataIntegrationCredentials.CredentialsType, hasCredentials: Bool, redirectUri: String, clientId: String? = nil, clientSecretLastFour: String? = nil) {
            self.credentialsType = credentialsType
            self.hasCredentials = hasCredentials
            self.redirectUri = redirectUri
            self.clientId = clientId
            self.clientSecretLastFour = clientSecretLastFour
        }
    }
}

extension WorkOS.DataIntegrationCredentials.CredentialsType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "shared": .shared
            case "custom": .custom
            case "organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .shared: "shared"
        case .custom: "custom"
        case .organization: "organization"
        case .other(let value): value
        }
    }
}

extension WorkOS.DataIntegrationCredentials {
    public enum CredentialsType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case shared
        case custom
        case organization
        case other(String)
    }
}
