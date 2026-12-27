public import JSON
public import JSON_Macros

extension WorkOS {
    public enum DataIntegrationCredentialsResponse: Hashable, Sendable, JSON.Coded {
        indirect case credential(WorkOS.DataIntegrationCredentialsResponse.Credential)
        indirect case error(WorkOS.DataIntegrationCredentialsResponse.Error)
        case other(JSON)
    }
}

extension WorkOS.DataIntegrationCredentialsResponse.Credential.Active {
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

extension WorkOS.DataIntegrationCredentialsResponse.Credential {
    public enum Active: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}

extension WorkOS.DataIntegrationCredentialsResponse.Error.Active {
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

extension WorkOS.DataIntegrationCredentialsResponse.Error.ErrorValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "not_installed": .notInstalled
            case "needs_reauthorization": .needsReauthorization
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .notInstalled: "not_installed"
        case .needsReauthorization: "needs_reauthorization"
        case .other(let value): value
        }
    }
}

extension WorkOS.DataIntegrationCredentialsResponse.Error {
    public enum Active: Hashable, Sendable, JSON.Coded {
        case `false`
    }
}

extension WorkOS.DataIntegrationCredentialsResponse.Error {
    public enum ErrorValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case notInstalled
        case needsReauthorization
        case other(String)
    }
}

extension WorkOS.DataIntegrationCredentialsResponse {
    public static var coder: WorkOS.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["active"] == .bool(true) { return .credential(try WorkOS.DataIntegrationCredentialsResponse.Credential.coder.parse(json: json)) }
                if json.isObject && json["active"] == .bool(false) { return .error(try WorkOS.DataIntegrationCredentialsResponse.Error.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .credential(let value): try WorkOS.DataIntegrationCredentialsResponse.Credential.coder.json(value)
                case .error(let value): try WorkOS.DataIntegrationCredentialsResponse.Error.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension WorkOS.DataIntegrationCredentialsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Credential: Hashable, Sendable, JSON.Coded {
        public let active: WorkOS.DataIntegrationCredentialsResponse.Credential.Active
        public var credential: WorkOS.DataIntegrationVendedCredential

        public init(credential: WorkOS.DataIntegrationVendedCredential) {
            self.credential = credential
            self.active = .`true`
        }

        private init(active: WorkOS.DataIntegrationCredentialsResponse.Credential.Active, credential: WorkOS.DataIntegrationVendedCredential) {
            self.active = active
            self.credential = credential
        }
    }
}

extension WorkOS.DataIntegrationCredentialsResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public let active: WorkOS.DataIntegrationCredentialsResponse.Error.Active
        public var error: WorkOS.DataIntegrationCredentialsResponse.Error.ErrorValue

        public init(error: WorkOS.DataIntegrationCredentialsResponse.Error.ErrorValue) {
            self.error = error
            self.active = .`false`
        }

        private init(active: WorkOS.DataIntegrationCredentialsResponse.Error.Active, error: WorkOS.DataIntegrationCredentialsResponse.Error.ErrorValue) {
            self.active = active
            self.error = error
        }
    }
}
