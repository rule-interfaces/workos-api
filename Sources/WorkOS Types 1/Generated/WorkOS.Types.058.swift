public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataIntegrationCredentialsInput: Hashable, Sendable, JSON.Coded {
        public var type: WorkOS.DataIntegrationCredentialsInput.TypeValue
        public var clientId: String?
        public var clientSecret: String?

        public init(type: WorkOS.DataIntegrationCredentialsInput.TypeValue, clientId: String? = nil, clientSecret: String? = nil) {
            self.type = type
            self.clientId = clientId
            self.clientSecret = clientSecret
        }
    }
}

extension WorkOS.DataIntegrationCredentialsInput.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "custom": .custom
            case "organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .custom: "custom"
        case .organization: "organization"
        case .other(let value): value
        }
    }
}

extension WorkOS.DataIntegrationCredentialsInput {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case custom
        case organization
        case other(String)
    }
}
