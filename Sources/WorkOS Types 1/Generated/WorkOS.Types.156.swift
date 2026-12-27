public import JSON
public import JSON_Macros

extension WorkOS {
    public enum DataIntegrationVendedCredential: Hashable, Sendable, JSON.Coded {
        indirect case oauth(WorkOS.DataIntegrationVendedCredential.Oauth)
        indirect case apiKey(WorkOS.DataIntegrationVendedCredential.ApiKey)
        indirect case clientCredentials(WorkOS.DataIntegrationVendedCredential.ClientCredentials)
        case other(JSON)
    }
}

extension WorkOS.DataIntegrationVendedCredential.Oauth.Object {
    public var description: String { rawValue }
}

extension WorkOS.DataIntegrationVendedCredential.Oauth.AuthMethod {
    public var description: String { rawValue }
}

extension WorkOS.DataIntegrationVendedCredential.Oauth {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case credential
    }
}

extension WorkOS.DataIntegrationVendedCredential.Oauth {
    public enum AuthMethod: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oauth
    }
}

extension WorkOS.DataIntegrationVendedCredential.ApiKey.Object {
    public var description: String { rawValue }
}

extension WorkOS.DataIntegrationVendedCredential.ApiKey.AuthMethod {
    public var description: String { rawValue }
}

extension WorkOS.DataIntegrationVendedCredential.ApiKey {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case credential
    }
}

extension WorkOS.DataIntegrationVendedCredential.ApiKey {
    public enum AuthMethod: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apiKey = "api_key"
    }
}

extension WorkOS.DataIntegrationVendedCredential.ClientCredentials.Object {
    public var description: String { rawValue }
}

extension WorkOS.DataIntegrationVendedCredential.ClientCredentials.AuthMethod {
    public var description: String { rawValue }
}

extension WorkOS.DataIntegrationVendedCredential.ClientCredentials {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case credential
    }
}

extension WorkOS.DataIntegrationVendedCredential.ClientCredentials {
    public enum AuthMethod: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clientCredentials = "client_credentials"
    }
}

extension WorkOS.DataIntegrationVendedCredential {
    public static var coder: WorkOS.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["object"] == .string("credential") && json["auth_method"] == .string("oauth") {
                    return .oauth(try WorkOS.DataIntegrationVendedCredential.Oauth.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("credential") && json["auth_method"] == .string("client_credentials") {
                    return .clientCredentials(try WorkOS.DataIntegrationVendedCredential.ClientCredentials.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("credential") && json["auth_method"] == .string("api_key") {
                    return .apiKey(try WorkOS.DataIntegrationVendedCredential.ApiKey.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .oauth(let value): try WorkOS.DataIntegrationVendedCredential.Oauth.coder.json(value)
                case .apiKey(let value): try WorkOS.DataIntegrationVendedCredential.ApiKey.coder.json(value)
                case .clientCredentials(let value): try WorkOS.DataIntegrationVendedCredential.ClientCredentials.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension WorkOS.DataIntegrationVendedCredential {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Oauth: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.DataIntegrationVendedCredential.Oauth.Object
        public let authMethod: WorkOS.DataIntegrationVendedCredential.Oauth.AuthMethod
        public var value: String
        public var scopes: [String]
        public var missingScopes: [String]
        public var metadata: JSON
        public var config: [String: String]
        public var expiresAt: String?

        public init(value: String, scopes: [String], missingScopes: [String], metadata: JSON, config: [String: String], expiresAt: String? = nil) {
            self.value = value
            self.scopes = scopes
            self.missingScopes = missingScopes
            self.metadata = metadata
            self.config = config
            self.expiresAt = expiresAt
            self.object = .credential
            self.authMethod = .oauth
        }

        private init(
            object: WorkOS.DataIntegrationVendedCredential.Oauth.Object,
            authMethod: WorkOS.DataIntegrationVendedCredential.Oauth.AuthMethod,
            value: String,
            scopes: [String],
            missingScopes: [String],
            metadata: JSON,
            config: [String: String],
            expiresAt: String?
        ) {
            self.object = object
            self.authMethod = authMethod
            self.value = value
            self.scopes = scopes
            self.missingScopes = missingScopes
            self.metadata = metadata
            self.config = config
            self.expiresAt = expiresAt
        }
    }
}

extension WorkOS.DataIntegrationVendedCredential {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiKey: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.DataIntegrationVendedCredential.ApiKey.Object
        public let authMethod: WorkOS.DataIntegrationVendedCredential.ApiKey.AuthMethod
        public var value: String
        public var config: [String: String]

        public init(value: String, config: [String: String]) {
            self.value = value
            self.config = config
            self.object = .credential
            self.authMethod = .apiKey
        }

        private init(object: WorkOS.DataIntegrationVendedCredential.ApiKey.Object, authMethod: WorkOS.DataIntegrationVendedCredential.ApiKey.AuthMethod, value: String, config: [String: String]) {
            self.object = object
            self.authMethod = authMethod
            self.value = value
            self.config = config
        }
    }
}

extension WorkOS.DataIntegrationVendedCredential {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClientCredentials: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.DataIntegrationVendedCredential.ClientCredentials.Object
        public let authMethod: WorkOS.DataIntegrationVendedCredential.ClientCredentials.AuthMethod
        public var value: String
        public var scopes: [String]
        public var missingScopes: [String]
        public var metadata: JSON
        public var config: [String: String]
        public var expiresAt: String?

        public init(value: String, scopes: [String], missingScopes: [String], metadata: JSON, config: [String: String], expiresAt: String? = nil) {
            self.value = value
            self.scopes = scopes
            self.missingScopes = missingScopes
            self.metadata = metadata
            self.config = config
            self.expiresAt = expiresAt
            self.object = .credential
            self.authMethod = .clientCredentials
        }

        private init(
            object: WorkOS.DataIntegrationVendedCredential.ClientCredentials.Object,
            authMethod: WorkOS.DataIntegrationVendedCredential.ClientCredentials.AuthMethod,
            value: String,
            scopes: [String],
            missingScopes: [String],
            metadata: JSON,
            config: [String: String],
            expiresAt: String?
        ) {
            self.object = object
            self.authMethod = authMethod
            self.value = value
            self.scopes = scopes
            self.missingScopes = missingScopes
            self.metadata = metadata
            self.config = config
            self.expiresAt = expiresAt
        }
    }
}
