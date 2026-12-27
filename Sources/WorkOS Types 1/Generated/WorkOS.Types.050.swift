public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateConnectionOidcOptions: Hashable, Sendable, JSON.Coded {
        public var discoveryEndpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var clientId: String
        public var clientSecret: String?
        public var redirectUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var pkce: Bool?
        public var tokenAuthenticationMethod: WorkOS.CreateConnectionOidcOptions.TokenAuthenticationMethod?
        public var jwtSigningKeyPair: WorkOS.CreateConnectionKeyPair?
        public var idTokenSignatureAlgorithm: WorkOS.CreateConnectionOidcOptions.IdTokenSignatureAlgorithm?
        public var fetchUserInfo: Bool?

        public init(
            discoveryEndpoint: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            clientId: String,
            clientSecret: String? = nil,
            redirectUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            pkce: Bool? = nil,
            tokenAuthenticationMethod: WorkOS.CreateConnectionOidcOptions.TokenAuthenticationMethod? = nil,
            jwtSigningKeyPair: WorkOS.CreateConnectionKeyPair? = nil,
            idTokenSignatureAlgorithm: WorkOS.CreateConnectionOidcOptions.IdTokenSignatureAlgorithm? = nil,
            fetchUserInfo: Bool? = nil
        ) {
            self.discoveryEndpoint = discoveryEndpoint
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.redirectUri = redirectUri
            self.pkce = pkce
            self.tokenAuthenticationMethod = tokenAuthenticationMethod
            self.jwtSigningKeyPair = jwtSigningKeyPair
            self.idTokenSignatureAlgorithm = idTokenSignatureAlgorithm
            self.fetchUserInfo = fetchUserInfo
        }
    }
}

extension WorkOS.CreateConnectionOidcOptions.TokenAuthenticationMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "client_secret_post": .clientSecretPost
            case "client_secret_basic": .clientSecretBasic
            case "private_key_jwt": .privateKeyJwt
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .clientSecretPost: "client_secret_post"
        case .clientSecretBasic: "client_secret_basic"
        case .privateKeyJwt: "private_key_jwt"
        case .other(let value): value
        }
    }
}

extension WorkOS.CreateConnectionOidcOptions.IdTokenSignatureAlgorithm {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ES256": .es256
            case "ES384": .es384
            case "ES512": .es512
            case "EdDSA": .edDsa
            case "HS256": .hs256
            case "HS384": .hs384
            case "HS512": .hs512
            case "PS256": .ps256
            case "PS384": .ps384
            case "PS512": .ps512
            case "RS256": .rs256
            case "RS384": .rs384
            case "RS512": .rs512
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .es256: "ES256"
        case .es384: "ES384"
        case .es512: "ES512"
        case .edDsa: "EdDSA"
        case .hs256: "HS256"
        case .hs384: "HS384"
        case .hs512: "HS512"
        case .ps256: "PS256"
        case .ps384: "PS384"
        case .ps512: "PS512"
        case .rs256: "RS256"
        case .rs384: "RS384"
        case .rs512: "RS512"
        case .other(let value): value
        }
    }
}

extension WorkOS.CreateConnectionOidcOptions {
    public enum TokenAuthenticationMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case clientSecretPost
        case clientSecretBasic
        case privateKeyJwt
        case other(String)
    }
}

extension WorkOS.CreateConnectionOidcOptions {
    public enum IdTokenSignatureAlgorithm: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case es256
        case es384
        case es512
        case edDsa
        case hs256
        case hs384
        case hs512
        case ps256
        case ps384
        case ps512
        case rs256
        case rs384
        case rs512
        case other(String)
    }
}
