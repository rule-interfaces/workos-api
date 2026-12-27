public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomProviderDefinition: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var authorizationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var tokenUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var refreshTokenUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var pkceEnabled: Bool?
        public var requestScopeSeparator: String?
        public var scopesRequired: Bool?
        public var clientSecretRequired: Bool?
        public var additionalAuthorizationParameters: [String: String]?
        public var tokenBodyContentType: String?
        public var authenticateVia: WorkOS.CustomProviderDefinition.AuthenticateVia?

        public init(
            name: String,
            authorizationUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            tokenUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            refreshTokenUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            pkceEnabled: Bool? = nil,
            requestScopeSeparator: String? = nil,
            scopesRequired: Bool? = nil,
            clientSecretRequired: Bool? = nil,
            additionalAuthorizationParameters: [String: String]? = nil,
            tokenBodyContentType: String? = nil,
            authenticateVia: WorkOS.CustomProviderDefinition.AuthenticateVia? = nil
        ) {
            self.name = name
            self.authorizationUrl = authorizationUrl
            self.tokenUrl = tokenUrl
            self.refreshTokenUrl = refreshTokenUrl
            self.pkceEnabled = pkceEnabled
            self.requestScopeSeparator = requestScopeSeparator
            self.scopesRequired = scopesRequired
            self.clientSecretRequired = clientSecretRequired
            self.additionalAuthorizationParameters = additionalAuthorizationParameters
            self.tokenBodyContentType = tokenBodyContentType
            self.authenticateVia = authenticateVia
        }
    }
}

extension WorkOS.CustomProviderDefinition.AuthenticateVia {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "request_body": .requestBody
            case "basic_auth_header": .basicAuthHeader
            case "none": .none
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .requestBody: "request_body"
        case .basicAuthHeader: "basic_auth_header"
        case .none: "none"
        case .other(let value): value
        }
    }
}

extension WorkOS.CustomProviderDefinition {
    public enum AuthenticateVia: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case requestBody
        case basicAuthHeader
        case none
        case other(String)
    }
}
