public import JSON
public import JSON_Macros

extension WorkOS {
    public enum DataIntegrationAccessTokenResponse: Hashable, Sendable, JSON.Coded {
        indirect case accessToken(WorkOS.DataIntegrationAccessTokenResponse.AccessToken)
        indirect case error(WorkOS.DataIntegrationAccessTokenResponse.Error)
        case other(JSON)
    }
}

extension WorkOS.DataIntegrationAccessTokenResponse.AccessToken.Active {
    public static var coder: WorkOS.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension WorkOS.DataIntegrationAccessTokenResponse.AccessToken.AccessTokenValue.Object {
    public var description: String { rawValue }
}

extension WorkOS.DataIntegrationAccessTokenResponse.AccessToken.AccessTokenValue {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accessToken = "access_token"
    }
}

extension WorkOS.DataIntegrationAccessTokenResponse.AccessToken {
    public enum Active: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension WorkOS.DataIntegrationAccessTokenResponse.AccessToken {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessTokenValue: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.DataIntegrationAccessTokenResponse.AccessToken.AccessTokenValue.Object
        public var accessToken: String
        public var scopes: [String]
        public var missingScopes: [String]
        public var expiresAt: String?

        public init(accessToken: String, scopes: [String], missingScopes: [String], expiresAt: String? = nil) {
            self.accessToken = accessToken
            self.scopes = scopes
            self.missingScopes = missingScopes
            self.expiresAt = expiresAt
            self.object = .accessToken
        }

        private init(object: WorkOS.DataIntegrationAccessTokenResponse.AccessToken.AccessTokenValue.Object, accessToken: String, scopes: [String], missingScopes: [String], expiresAt: String?) {
            self.object = object
            self.accessToken = accessToken
            self.scopes = scopes
            self.missingScopes = missingScopes
            self.expiresAt = expiresAt
        }
    }
}

extension WorkOS.DataIntegrationAccessTokenResponse.Error.Active {
    public static var coder: WorkOS.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(false) else { throw .typeMismatch(expected: "false", got: "another value") }
                return .`false`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(false) }
        )
    }
}

extension WorkOS.DataIntegrationAccessTokenResponse.Error.ErrorValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "needs_reauthorization": .needsReauthorization
            case "not_installed": .notInstalled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .needsReauthorization: "needs_reauthorization"
        case .notInstalled: "not_installed"
        case .other(let value): value
        }
    }
}

extension WorkOS.DataIntegrationAccessTokenResponse.Error {
    public enum Active: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}

extension WorkOS.DataIntegrationAccessTokenResponse.Error {
    public enum ErrorValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case needsReauthorization
        case notInstalled
        case other(String)
    }
}

extension WorkOS.DataIntegrationAccessTokenResponse {
    public static var coder: WorkOS.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["active"] == .bool(true) { return .accessToken(try WorkOS.DataIntegrationAccessTokenResponse.AccessToken.coder.parse(json: json)) }
                if json.isObject && json["active"] == .bool(false) { return .error(try WorkOS.DataIntegrationAccessTokenResponse.Error.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .accessToken(let value): try WorkOS.DataIntegrationAccessTokenResponse.AccessToken.coder.json(value)
                case .error(let value): try WorkOS.DataIntegrationAccessTokenResponse.Error.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension WorkOS.DataIntegrationAccessTokenResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessToken: Hashable, Sendable, JSON.Coded {
        public let active: WorkOS.DataIntegrationAccessTokenResponse.AccessToken.Active
        public var accessToken: WorkOS.DataIntegrationAccessTokenResponse.AccessToken.AccessTokenValue

        public init(accessToken: WorkOS.DataIntegrationAccessTokenResponse.AccessToken.AccessTokenValue) {
            self.accessToken = accessToken
            self.active = .`true`
        }

        private init(active: WorkOS.DataIntegrationAccessTokenResponse.AccessToken.Active, accessToken: WorkOS.DataIntegrationAccessTokenResponse.AccessToken.AccessTokenValue) {
            self.active = active
            self.accessToken = accessToken
        }
    }
}

extension WorkOS.DataIntegrationAccessTokenResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public let active: WorkOS.DataIntegrationAccessTokenResponse.Error.Active
        public var error: WorkOS.DataIntegrationAccessTokenResponse.Error.ErrorValue

        public init(error: WorkOS.DataIntegrationAccessTokenResponse.Error.ErrorValue) {
            self.error = error
            self.active = .`false`
        }

        private init(active: WorkOS.DataIntegrationAccessTokenResponse.Error.Active, error: WorkOS.DataIntegrationAccessTokenResponse.Error.ErrorValue) {
            self.active = active
            self.error = error
        }
    }
}
