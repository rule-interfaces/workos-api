public import Coder
public import Email
import Email_JSON
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts2.Radar {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attempts: Attempts.Interface, Sendable {
        public protocol Interface {
            func create(_ request: WorkOSContracts2.Radar.Attempts.Request.Create) async throws(WorkOS.Failure) -> WorkOS.RadarStandaloneResponse
            func update(id: String, _ request: WorkOSContracts2.Radar.Attempts.Request.Update) async throws(WorkOS.Failure)
        }
    }
}

extension WorkOSContracts2.Radar.Attempts: HTTP.Interface {}

extension WorkOSContracts2.Radar.Attempts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "radar/attempts"
        HTTP.Body.json(WorkOSContracts2.Radar.Attempts.Request.Create.self)
    }
}

extension WorkOSContracts2.Radar.Attempts.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "radar/attempts"
        \.id
        HTTP.Body.json(WorkOSContracts2.Radar.Attempts.Request.Update.self)
    }
}

extension WorkOSContracts2.Radar.Attempts {
    public enum Request {}
}

extension WorkOSContracts2.Radar.Attempts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var ipAddress: String
        public var userAgent: String
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var authMethod: WorkOSContracts2.Radar.Attempts.Request.Create.AuthMethod
        public var action: WorkOSContracts2.Radar.Attempts.Request.Create.Action
        public var signalsId: String?

        public init(
            ipAddress: String,
            userAgent: String,
            email: Coder::Coder.Text<Email::Email.Address>,
            authMethod: WorkOSContracts2.Radar.Attempts.Request.Create.AuthMethod,
            action: WorkOSContracts2.Radar.Attempts.Request.Create.Action,
            signalsId: String? = nil
        ) {
            self.ipAddress = ipAddress
            self.userAgent = userAgent
            self.email = email
            self.authMethod = authMethod
            self.action = action
            self.signalsId = signalsId
        }
    }
}

extension WorkOSContracts2.Radar.Attempts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var challengeStatus: String?
        public var attemptStatus: String?

        public init(challengeStatus: String? = nil, attemptStatus: String? = nil) {
            self.challengeStatus = challengeStatus
            self.attemptStatus = attemptStatus
        }
    }
}

extension WorkOSContracts2.Radar.Attempts.Request.Create.AuthMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Password": .password
            case "Passkey": .passkey
            case "Authenticator": .authenticator
            case "SMS_OTP": .smsOtp
            case "Email_OTP": .emailOtp
            case "Social": .social
            case "SSO": .sso
            case "Other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .password: "Password"
        case .passkey: "Passkey"
        case .authenticator: "Authenticator"
        case .smsOtp: "SMS_OTP"
        case .emailOtp: "Email_OTP"
        case .social: "Social"
        case .sso: "SSO"
        case .other: "Other"
        case .otherValue(let value): value
        }
    }
}

extension WorkOSContracts2.Radar.Attempts.Request.Create.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sign-up": .signUp
            case "sign-in": .signIn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .signUp: "sign-up"
        case .signIn: "sign-in"
        case .other(let value): value
        }
    }
}

extension WorkOSContracts2.Radar.Attempts.Request.Create {
    public enum AuthMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case password
        case passkey
        case authenticator
        case smsOtp
        case emailOtp
        case social
        case sso
        case other
        case otherValue(String)
    }
}

extension WorkOSContracts2.Radar.Attempts.Request.Create {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case signUp
        case signIn
        case other(String)
    }
}
