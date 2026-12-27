public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts3.UserManagement {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authenticate: Authenticate.Interface, Sendable {
        public protocol Interface {
            func create(_ request: WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody) async throws(WorkOS.Failure) -> WorkOS.AuthenticateResponse
        }
    }
}

extension WorkOSContracts3.UserManagement.Authenticate: HTTP.Interface {}

extension WorkOSContracts3.UserManagement.Authenticate.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "user_management/authenticate"
        HTTP.Body.json(WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.self)
    }
}

extension WorkOSContracts3.UserManagement.Authenticate {
    public enum Request {}
}

extension WorkOSContracts3.UserManagement.Authenticate.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case authorizationCode(WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.AuthorizationCode)
        indirect case password(WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.Password)
        indirect case refreshToken(WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.RefreshToken)
        indirect case urnWorkosOauthGrantTypeMagicAuthCode(WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeMagicAuthCode)
        indirect case urnWorkosOauthGrantTypeEmailVerificationCode(WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeEmailVerificationCode)
        indirect case urnWorkosOauthGrantTypeMfaTotp(WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeMfaTotp)
        indirect case urnWorkosOauthGrantTypeEmailCompletion(WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeEmailCompletion)
        indirect case urnWorkosOauthGrantTypeOrganizationSelection(WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeOrganizationSelection)
        indirect case urnWorkosOauthGrantTypeRadarEmailChallengeCode(WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeRadarEmailChallengeCode)
        indirect case urnWorkosOauthGrantTypeRadarSmsChallengeCode(WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeRadarSmsChallengeCode)
        indirect case urnIetfParamsOauthGrantTypeDeviceCode(WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnIetfParamsOauthGrantTypeDeviceCode)
        case other(JSON)
    }
}

extension WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.AuthorizationCode.GrantType {
    public var description: String { rawValue }
}

extension WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.AuthorizationCode {
    public enum GrantType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case authorizationCode = "authorization_code"
    }
}

extension WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.Password.GrantType {
    public var description: String { rawValue }
}

extension WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.Password {
    public enum GrantType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case password
    }
}

extension WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.RefreshToken.GrantType {
    public var description: String { rawValue }
}

extension WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.RefreshToken {
    public enum GrantType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case refreshToken = "refresh_token"
    }
}

extension WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeMagicAuthCode.GrantType {
    public var description: String { rawValue }
}

extension WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeMagicAuthCode {
    public enum GrantType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case urnWorkosOauthGrantTypeMagicAuthCode = "urn:workos:oauth:grant-type:magic-auth:code"
    }
}

extension WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeEmailVerificationCode.GrantType {
    public var description: String { rawValue }
}

extension WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeEmailVerificationCode {
    public enum GrantType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case urnWorkosOauthGrantTypeEmailVerificationCode = "urn:workos:oauth:grant-type:email-verification:code"
    }
}

extension WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeMfaTotp.GrantType {
    public var description: String { rawValue }
}

extension WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeMfaTotp {
    public enum GrantType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case urnWorkosOauthGrantTypeMfaTotp = "urn:workos:oauth:grant-type:mfa-totp"
    }
}

extension WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeEmailCompletion.GrantType {
    public var description: String { rawValue }
}

extension WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeEmailCompletion {
    public enum GrantType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case urnWorkosOauthGrantTypeEmailCompletion = "urn:workos:oauth:grant-type:email-completion"
    }
}

extension WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeOrganizationSelection.GrantType {
    public var description: String { rawValue }
}

extension WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeOrganizationSelection {
    public enum GrantType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case urnWorkosOauthGrantTypeOrganizationSelection = "urn:workos:oauth:grant-type:organization-selection"
    }
}

extension WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeRadarEmailChallengeCode.GrantType {
    public var description: String { rawValue }
}

extension WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeRadarEmailChallengeCode {
    public enum GrantType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case urnWorkosOauthGrantTypeRadarEmailChallengeCode = "urn:workos:oauth:grant-type:radar-email-challenge:code"
    }
}

extension WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeRadarSmsChallengeCode.GrantType {
    public var description: String { rawValue }
}

extension WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeRadarSmsChallengeCode {
    public enum GrantType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case urnWorkosOauthGrantTypeRadarSmsChallengeCode = "urn:workos:oauth:grant-type:radar-sms-challenge:code"
    }
}

extension WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnIetfParamsOauthGrantTypeDeviceCode.GrantType {
    public var description: String { rawValue }
}

extension WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnIetfParamsOauthGrantTypeDeviceCode {
    public enum GrantType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case urnIetfParamsOauthGrantTypeDeviceCode = "urn:ietf:params:oauth:grant-type:device_code"
    }
}

extension WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody {
    public static var coder: WorkOS.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["grant_type"] == .string("urn:workos:oauth:grant-type:mfa-totp") {
                    return .urnWorkosOauthGrantTypeMfaTotp(try WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeMfaTotp.coder.parse(json: json))
                }
                if json.isObject && json["grant_type"] == .string("urn:workos:oauth:grant-type:radar-email-challenge:code") {
                    return .urnWorkosOauthGrantTypeRadarEmailChallengeCode(
                        try WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeRadarEmailChallengeCode.coder.parse(json: json)
                    )
                }
                if json.isObject && json["grant_type"] == .string("password") {
                    return .password(try WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.Password.coder.parse(json: json))
                }
                if json.isObject && json["grant_type"] == .string("urn:workos:oauth:grant-type:magic-auth:code") {
                    return .urnWorkosOauthGrantTypeMagicAuthCode(try WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeMagicAuthCode.coder.parse(json: json))
                }
                if json.isObject && json["grant_type"] == .string("urn:workos:oauth:grant-type:email-verification:code") {
                    return .urnWorkosOauthGrantTypeEmailVerificationCode(
                        try WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeEmailVerificationCode.coder.parse(json: json)
                    )
                }
                if json.isObject && json["grant_type"] == .string("urn:workos:oauth:grant-type:email-completion") {
                    return .urnWorkosOauthGrantTypeEmailCompletion(try WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeEmailCompletion.coder.parse(json: json))
                }
                if json.isObject && json["grant_type"] == .string("urn:workos:oauth:grant-type:organization-selection") {
                    return .urnWorkosOauthGrantTypeOrganizationSelection(
                        try WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeOrganizationSelection.coder.parse(json: json)
                    )
                }
                if json.isObject && json["grant_type"] == .string("urn:workos:oauth:grant-type:radar-sms-challenge:code") {
                    return .urnWorkosOauthGrantTypeRadarSmsChallengeCode(
                        try WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeRadarSmsChallengeCode.coder.parse(json: json)
                    )
                }
                if json.isObject && json["grant_type"] == .string("authorization_code") {
                    return .authorizationCode(try WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.AuthorizationCode.coder.parse(json: json))
                }
                if json.isObject && json["grant_type"] == .string("refresh_token") {
                    return .refreshToken(try WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.RefreshToken.coder.parse(json: json))
                }
                if json.isObject && json["grant_type"] == .string("urn:ietf:params:oauth:grant-type:device_code") {
                    return .urnIetfParamsOauthGrantTypeDeviceCode(try WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnIetfParamsOauthGrantTypeDeviceCode.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .authorizationCode(let value): try WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.AuthorizationCode.coder.json(value)
                case .password(let value): try WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.Password.coder.json(value)
                case .refreshToken(let value): try WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.RefreshToken.coder.json(value)
                case .urnWorkosOauthGrantTypeMagicAuthCode(let value): try WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeMagicAuthCode.coder.json(value)

                case .urnWorkosOauthGrantTypeEmailVerificationCode(let value):
                    try WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeEmailVerificationCode.coder.json(value)

                case .urnWorkosOauthGrantTypeMfaTotp(let value): try WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeMfaTotp.coder.json(value)
                case .urnWorkosOauthGrantTypeEmailCompletion(let value): try WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeEmailCompletion.coder.json(value)

                case .urnWorkosOauthGrantTypeOrganizationSelection(let value):
                    try WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeOrganizationSelection.coder.json(value)

                case .urnWorkosOauthGrantTypeRadarEmailChallengeCode(let value):
                    try WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeRadarEmailChallengeCode.coder.json(value)

                case .urnWorkosOauthGrantTypeRadarSmsChallengeCode(let value):
                    try WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeRadarSmsChallengeCode.coder.json(value)

                case .urnIetfParamsOauthGrantTypeDeviceCode(let value): try WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnIetfParamsOauthGrantTypeDeviceCode.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizationCode: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public let grantType: WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.AuthorizationCode.GrantType
        public var code: String
        public var clientSecret: String?
        public var codeVerifier: String?
        public var invitationToken: String?
        public var ipAddress: String?
        public var deviceId: String?
        public var userAgent: String?
        public var signalsId: String?

        public init(
            clientId: String,
            code: String,
            clientSecret: String? = nil,
            codeVerifier: String? = nil,
            invitationToken: String? = nil,
            ipAddress: String? = nil,
            deviceId: String? = nil,
            userAgent: String? = nil,
            signalsId: String? = nil
        ) {
            self.clientId = clientId
            self.code = code
            self.clientSecret = clientSecret
            self.codeVerifier = codeVerifier
            self.invitationToken = invitationToken
            self.ipAddress = ipAddress
            self.deviceId = deviceId
            self.userAgent = userAgent
            self.signalsId = signalsId
            self.grantType = .authorizationCode
        }

        private init(
            clientId: String,
            grantType: WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.AuthorizationCode.GrantType,
            code: String,
            clientSecret: String?,
            codeVerifier: String?,
            invitationToken: String?,
            ipAddress: String?,
            deviceId: String?,
            userAgent: String?,
            signalsId: String?
        ) {
            self.clientId = clientId
            self.grantType = grantType
            self.code = code
            self.clientSecret = clientSecret
            self.codeVerifier = codeVerifier
            self.invitationToken = invitationToken
            self.ipAddress = ipAddress
            self.deviceId = deviceId
            self.userAgent = userAgent
            self.signalsId = signalsId
        }
    }
}

extension WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Password: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var clientSecret: String
        public let grantType: WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.Password.GrantType
        public var email: String
        public var password: String
        public var invitationToken: String?
        public var ipAddress: String?
        public var deviceId: String?
        public var userAgent: String?
        public var signalsId: String?
        public var radarAuthAttemptId: String?

        public init(
            clientId: String,
            clientSecret: String,
            email: String,
            password: String,
            invitationToken: String? = nil,
            ipAddress: String? = nil,
            deviceId: String? = nil,
            userAgent: String? = nil,
            signalsId: String? = nil,
            radarAuthAttemptId: String? = nil
        ) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.email = email
            self.password = password
            self.invitationToken = invitationToken
            self.ipAddress = ipAddress
            self.deviceId = deviceId
            self.userAgent = userAgent
            self.signalsId = signalsId
            self.radarAuthAttemptId = radarAuthAttemptId
            self.grantType = .password
        }

        private init(
            clientId: String,
            clientSecret: String,
            grantType: WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.Password.GrantType,
            email: String,
            password: String,
            invitationToken: String?,
            ipAddress: String?,
            deviceId: String?,
            userAgent: String?,
            signalsId: String?,
            radarAuthAttemptId: String?
        ) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.grantType = grantType
            self.email = email
            self.password = password
            self.invitationToken = invitationToken
            self.ipAddress = ipAddress
            self.deviceId = deviceId
            self.userAgent = userAgent
            self.signalsId = signalsId
            self.radarAuthAttemptId = radarAuthAttemptId
        }
    }
}

extension WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RefreshToken: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public let grantType: WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.RefreshToken.GrantType
        public var refreshToken: String
        public var clientSecret: String?
        public var organizationId: String?
        public var ipAddress: String?
        public var deviceId: String?
        public var userAgent: String?

        public init(clientId: String, refreshToken: String, clientSecret: String? = nil, organizationId: String? = nil, ipAddress: String? = nil, deviceId: String? = nil, userAgent: String? = nil) {
            self.clientId = clientId
            self.refreshToken = refreshToken
            self.clientSecret = clientSecret
            self.organizationId = organizationId
            self.ipAddress = ipAddress
            self.deviceId = deviceId
            self.userAgent = userAgent
            self.grantType = .refreshToken
        }

        private init(
            clientId: String,
            grantType: WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.RefreshToken.GrantType,
            refreshToken: String,
            clientSecret: String?,
            organizationId: String?,
            ipAddress: String?,
            deviceId: String?,
            userAgent: String?
        ) {
            self.clientId = clientId
            self.grantType = grantType
            self.refreshToken = refreshToken
            self.clientSecret = clientSecret
            self.organizationId = organizationId
            self.ipAddress = ipAddress
            self.deviceId = deviceId
            self.userAgent = userAgent
        }
    }
}

extension WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UrnWorkosOauthGrantTypeMagicAuthCode: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var clientSecret: String
        public let grantType: WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeMagicAuthCode.GrantType
        public var code: String
        public var email: String
        public var invitationToken: String?
        public var ipAddress: String?
        public var deviceId: String?
        public var userAgent: String?
        public var radarAuthAttemptId: String?

        public init(
            clientId: String,
            clientSecret: String,
            code: String,
            email: String,
            invitationToken: String? = nil,
            ipAddress: String? = nil,
            deviceId: String? = nil,
            userAgent: String? = nil,
            radarAuthAttemptId: String? = nil
        ) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.code = code
            self.email = email
            self.invitationToken = invitationToken
            self.ipAddress = ipAddress
            self.deviceId = deviceId
            self.userAgent = userAgent
            self.radarAuthAttemptId = radarAuthAttemptId
            self.grantType = .urnWorkosOauthGrantTypeMagicAuthCode
        }

        private init(
            clientId: String,
            clientSecret: String,
            grantType: WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeMagicAuthCode.GrantType,
            code: String,
            email: String,
            invitationToken: String?,
            ipAddress: String?,
            deviceId: String?,
            userAgent: String?,
            radarAuthAttemptId: String?
        ) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.grantType = grantType
            self.code = code
            self.email = email
            self.invitationToken = invitationToken
            self.ipAddress = ipAddress
            self.deviceId = deviceId
            self.userAgent = userAgent
            self.radarAuthAttemptId = radarAuthAttemptId
        }
    }
}

extension WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UrnWorkosOauthGrantTypeEmailVerificationCode: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var clientSecret: String
        public let grantType: WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeEmailVerificationCode.GrantType
        public var code: String
        public var pendingAuthenticationToken: String
        public var ipAddress: String?
        public var deviceId: String?
        public var userAgent: String?

        public init(clientId: String, clientSecret: String, code: String, pendingAuthenticationToken: String, ipAddress: String? = nil, deviceId: String? = nil, userAgent: String? = nil) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.code = code
            self.pendingAuthenticationToken = pendingAuthenticationToken
            self.ipAddress = ipAddress
            self.deviceId = deviceId
            self.userAgent = userAgent
            self.grantType = .urnWorkosOauthGrantTypeEmailVerificationCode
        }

        private init(
            clientId: String,
            clientSecret: String,
            grantType: WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeEmailVerificationCode.GrantType,
            code: String,
            pendingAuthenticationToken: String,
            ipAddress: String?,
            deviceId: String?,
            userAgent: String?
        ) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.grantType = grantType
            self.code = code
            self.pendingAuthenticationToken = pendingAuthenticationToken
            self.ipAddress = ipAddress
            self.deviceId = deviceId
            self.userAgent = userAgent
        }
    }
}

extension WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UrnWorkosOauthGrantTypeMfaTotp: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var clientSecret: String
        public let grantType: WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeMfaTotp.GrantType
        public var code: String
        public var pendingAuthenticationToken: String
        public var authenticationChallengeId: String
        public var ipAddress: String?
        public var deviceId: String?
        public var userAgent: String?

        public init(
            clientId: String,
            clientSecret: String,
            code: String,
            pendingAuthenticationToken: String,
            authenticationChallengeId: String,
            ipAddress: String? = nil,
            deviceId: String? = nil,
            userAgent: String? = nil
        ) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.code = code
            self.pendingAuthenticationToken = pendingAuthenticationToken
            self.authenticationChallengeId = authenticationChallengeId
            self.ipAddress = ipAddress
            self.deviceId = deviceId
            self.userAgent = userAgent
            self.grantType = .urnWorkosOauthGrantTypeMfaTotp
        }

        private init(
            clientId: String,
            clientSecret: String,
            grantType: WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeMfaTotp.GrantType,
            code: String,
            pendingAuthenticationToken: String,
            authenticationChallengeId: String,
            ipAddress: String?,
            deviceId: String?,
            userAgent: String?
        ) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.grantType = grantType
            self.code = code
            self.pendingAuthenticationToken = pendingAuthenticationToken
            self.authenticationChallengeId = authenticationChallengeId
            self.ipAddress = ipAddress
            self.deviceId = deviceId
            self.userAgent = userAgent
        }
    }
}

extension WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UrnWorkosOauthGrantTypeEmailCompletion: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var clientSecret: String
        public let grantType: WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeEmailCompletion.GrantType
        public var emailCompletionToken: String
        public var email: String
        public var ipAddress: String?
        public var deviceId: String?
        public var userAgent: String?
        public var signalsId: String?

        public init(
            clientId: String,
            clientSecret: String,
            emailCompletionToken: String,
            email: String,
            ipAddress: String? = nil,
            deviceId: String? = nil,
            userAgent: String? = nil,
            signalsId: String? = nil
        ) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.emailCompletionToken = emailCompletionToken
            self.email = email
            self.ipAddress = ipAddress
            self.deviceId = deviceId
            self.userAgent = userAgent
            self.signalsId = signalsId
            self.grantType = .urnWorkosOauthGrantTypeEmailCompletion
        }

        private init(
            clientId: String,
            clientSecret: String,
            grantType: WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeEmailCompletion.GrantType,
            emailCompletionToken: String,
            email: String,
            ipAddress: String?,
            deviceId: String?,
            userAgent: String?,
            signalsId: String?
        ) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.grantType = grantType
            self.emailCompletionToken = emailCompletionToken
            self.email = email
            self.ipAddress = ipAddress
            self.deviceId = deviceId
            self.userAgent = userAgent
            self.signalsId = signalsId
        }
    }
}

extension WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UrnWorkosOauthGrantTypeOrganizationSelection: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var clientSecret: String
        public let grantType: WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeOrganizationSelection.GrantType
        public var pendingAuthenticationToken: String
        public var organizationId: String
        public var ipAddress: String?
        public var deviceId: String?
        public var userAgent: String?

        public init(clientId: String, clientSecret: String, pendingAuthenticationToken: String, organizationId: String, ipAddress: String? = nil, deviceId: String? = nil, userAgent: String? = nil) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.pendingAuthenticationToken = pendingAuthenticationToken
            self.organizationId = organizationId
            self.ipAddress = ipAddress
            self.deviceId = deviceId
            self.userAgent = userAgent
            self.grantType = .urnWorkosOauthGrantTypeOrganizationSelection
        }

        private init(
            clientId: String,
            clientSecret: String,
            grantType: WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeOrganizationSelection.GrantType,
            pendingAuthenticationToken: String,
            organizationId: String,
            ipAddress: String?,
            deviceId: String?,
            userAgent: String?
        ) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.grantType = grantType
            self.pendingAuthenticationToken = pendingAuthenticationToken
            self.organizationId = organizationId
            self.ipAddress = ipAddress
            self.deviceId = deviceId
            self.userAgent = userAgent
        }
    }
}

extension WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UrnWorkosOauthGrantTypeRadarEmailChallengeCode: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var clientSecret: String
        public let grantType: WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeRadarEmailChallengeCode.GrantType
        public var code: String
        public var radarChallengeId: String
        public var pendingAuthenticationToken: String
        public var ipAddress: String?
        public var deviceId: String?
        public var userAgent: String?

        public init(
            clientId: String,
            clientSecret: String,
            code: String,
            radarChallengeId: String,
            pendingAuthenticationToken: String,
            ipAddress: String? = nil,
            deviceId: String? = nil,
            userAgent: String? = nil
        ) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.code = code
            self.radarChallengeId = radarChallengeId
            self.pendingAuthenticationToken = pendingAuthenticationToken
            self.ipAddress = ipAddress
            self.deviceId = deviceId
            self.userAgent = userAgent
            self.grantType = .urnWorkosOauthGrantTypeRadarEmailChallengeCode
        }

        private init(
            clientId: String,
            clientSecret: String,
            grantType: WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeRadarEmailChallengeCode.GrantType,
            code: String,
            radarChallengeId: String,
            pendingAuthenticationToken: String,
            ipAddress: String?,
            deviceId: String?,
            userAgent: String?
        ) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.grantType = grantType
            self.code = code
            self.radarChallengeId = radarChallengeId
            self.pendingAuthenticationToken = pendingAuthenticationToken
            self.ipAddress = ipAddress
            self.deviceId = deviceId
            self.userAgent = userAgent
        }
    }
}

extension WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UrnWorkosOauthGrantTypeRadarSmsChallengeCode: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var clientSecret: String
        public let grantType: WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeRadarSmsChallengeCode.GrantType
        public var code: String
        public var pendingAuthenticationToken: String
        public var verificationId: String?
        public var phoneNumber: String?
        public var ipAddress: String?
        public var deviceId: String?
        public var userAgent: String?

        public init(
            clientId: String,
            clientSecret: String,
            code: String,
            pendingAuthenticationToken: String,
            verificationId: String? = nil,
            phoneNumber: String? = nil,
            ipAddress: String? = nil,
            deviceId: String? = nil,
            userAgent: String? = nil
        ) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.code = code
            self.pendingAuthenticationToken = pendingAuthenticationToken
            self.verificationId = verificationId
            self.phoneNumber = phoneNumber
            self.ipAddress = ipAddress
            self.deviceId = deviceId
            self.userAgent = userAgent
            self.grantType = .urnWorkosOauthGrantTypeRadarSmsChallengeCode
        }

        private init(
            clientId: String,
            clientSecret: String,
            grantType: WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnWorkosOauthGrantTypeRadarSmsChallengeCode.GrantType,
            code: String,
            pendingAuthenticationToken: String,
            verificationId: String?,
            phoneNumber: String?,
            ipAddress: String?,
            deviceId: String?,
            userAgent: String?
        ) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.grantType = grantType
            self.code = code
            self.pendingAuthenticationToken = pendingAuthenticationToken
            self.verificationId = verificationId
            self.phoneNumber = phoneNumber
            self.ipAddress = ipAddress
            self.deviceId = deviceId
            self.userAgent = userAgent
        }
    }
}

extension WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UrnIetfParamsOauthGrantTypeDeviceCode: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public let grantType: WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnIetfParamsOauthGrantTypeDeviceCode.GrantType
        public var deviceCode: String
        public var ipAddress: String?
        public var deviceId: String?
        public var userAgent: String?

        public init(clientId: String, deviceCode: String, ipAddress: String? = nil, deviceId: String? = nil, userAgent: String? = nil) {
            self.clientId = clientId
            self.deviceCode = deviceCode
            self.ipAddress = ipAddress
            self.deviceId = deviceId
            self.userAgent = userAgent
            self.grantType = .urnIetfParamsOauthGrantTypeDeviceCode
        }

        private init(
            clientId: String,
            grantType: WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody.UrnIetfParamsOauthGrantTypeDeviceCode.GrantType,
            deviceCode: String,
            ipAddress: String?,
            deviceId: String?,
            userAgent: String?
        ) {
            self.clientId = clientId
            self.grantType = grantType
            self.deviceCode = deviceCode
            self.ipAddress = ipAddress
            self.deviceId = deviceId
            self.userAgent = userAgent
        }
    }
}
