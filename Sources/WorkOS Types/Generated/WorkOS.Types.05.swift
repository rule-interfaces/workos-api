public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import WorkOS_Types_1

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarDetection: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.RadarDetection.Object
        public var id: String
        public var attemptId: String
        public var control: WorkOS.RadarDetection.Control
        public var verdict: WorkOS.RadarDetection.Verdict
        public var ipAddress: String
        public var location: WorkOS.RadarDetection.Location
        public var userAgent: String
        public var email: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var challengeType: WorkOS.RadarDetection.ChallengeType?
        public var evidence: WorkOS.RadarDetectionEvidence?
        public var userId: String?
        public var action: WorkOS.RadarDetection.Action?
        public var authMethod: WorkOS.RadarDetection.AuthMethod?

        public init(
            id: String,
            attemptId: String,
            control: WorkOS.RadarDetection.Control,
            verdict: WorkOS.RadarDetection.Verdict,
            ipAddress: String,
            location: WorkOS.RadarDetection.Location,
            userAgent: String,
            email: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            challengeType: WorkOS.RadarDetection.ChallengeType? = nil,
            evidence: WorkOS.RadarDetectionEvidence? = nil,
            userId: String? = nil,
            action: WorkOS.RadarDetection.Action? = nil,
            authMethod: WorkOS.RadarDetection.AuthMethod? = nil
        ) {
            self.id = id
            self.attemptId = attemptId
            self.control = control
            self.verdict = verdict
            self.ipAddress = ipAddress
            self.location = location
            self.userAgent = userAgent
            self.email = email
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.challengeType = challengeType
            self.evidence = evidence
            self.userId = userId
            self.action = action
            self.authMethod = authMethod
            self.object = .radarDetection
        }

        private init(
            object: WorkOS.RadarDetection.Object,
            id: String,
            attemptId: String,
            control: WorkOS.RadarDetection.Control,
            verdict: WorkOS.RadarDetection.Verdict,
            ipAddress: String,
            location: WorkOS.RadarDetection.Location,
            userAgent: String,
            email: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            challengeType: WorkOS.RadarDetection.ChallengeType?,
            evidence: WorkOS.RadarDetectionEvidence?,
            userId: String?,
            action: WorkOS.RadarDetection.Action?,
            authMethod: WorkOS.RadarDetection.AuthMethod?
        ) {
            self.object = object
            self.id = id
            self.attemptId = attemptId
            self.control = control
            self.verdict = verdict
            self.ipAddress = ipAddress
            self.location = location
            self.userAgent = userAgent
            self.email = email
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.challengeType = challengeType
            self.evidence = evidence
            self.userId = userId
            self.action = action
            self.authMethod = authMethod
        }
    }
}

extension WorkOS.RadarDetection.Object {
    public var description: String { rawValue }
}

extension WorkOS.RadarDetection.Control {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bot_detection": .botDetection
            case "brute_force_attack": .bruteForceAttack
            case "domain_protections": .domainProtections
            case "impossible_travel": .impossibleTravel
            case "repeat_sign_up": .repeatSignUp
            case "stale_account": .staleAccount
            case "unrecognized_device": .unrecognizedDevice
            case "restriction": .restriction
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .botDetection: "bot_detection"
        case .bruteForceAttack: "brute_force_attack"
        case .domainProtections: "domain_protections"
        case .impossibleTravel: "impossible_travel"
        case .repeatSignUp: "repeat_sign_up"
        case .staleAccount: "stale_account"
        case .unrecognizedDevice: "unrecognized_device"
        case .restriction: "restriction"
        case .other(let value): value
        }
    }
}

extension WorkOS.RadarDetection.Verdict {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "block": .block
            case "challenge": .challenge
            case "log": .log
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .block: "block"
        case .challenge: "challenge"
        case .log: "log"
        case .other(let value): value
        }
    }
}

extension WorkOS.RadarDetection.ChallengeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "email": .email
            case "sms": .sms
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .email: "email"
        case .sms: "sms"
        case .other(let value): value
        }
    }
}

extension WorkOS.RadarDetection.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "signup": .signup
            case "login": .login
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .signup: "signup"
        case .login: "login"
        case .other(let value): value
        }
    }
}

extension WorkOS.RadarDetection.AuthMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "password": .password
            case "passkey": .passkey
            case "magic_auth": .magicAuth
            case "oauth": .oauth
            case "sso": .sso
            case "authenticator": .authenticator
            case "sms_otp": .smsOtp
            case "other": .other
            default: .otherValue(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .password: "password"
        case .passkey: "passkey"
        case .magicAuth: "magic_auth"
        case .oauth: "oauth"
        case .sso: "sso"
        case .authenticator: "authenticator"
        case .smsOtp: "sms_otp"
        case .other: "other"
        case .otherValue(let value): value
        }
    }
}

extension WorkOS.RadarDetection {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case radarDetection = "radar_detection"
    }
}

extension WorkOS.RadarDetection {
    public enum Control: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case botDetection
        case bruteForceAttack
        case domainProtections
        case impossibleTravel
        case repeatSignUp
        case staleAccount
        case unrecognizedDevice
        case restriction
        case other(String)
    }
}

extension WorkOS.RadarDetection {
    public enum Verdict: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case block
        case challenge
        case log
        case other(String)
    }
}

extension WorkOS.RadarDetection {
    public enum ChallengeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case email
        case sms
        case other(String)
    }
}

extension WorkOS.RadarDetection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Location: Hashable, Sendable, JSON.Coded {
        public var city: String?
        public var country: String?

        public init(city: String? = nil, country: String? = nil) {
            self.city = city
            self.country = country
        }
    }
}

extension WorkOS.RadarDetection {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case signup
        case login
        case other(String)
    }
}

extension WorkOS.RadarDetection {
    public enum AuthMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case password
        case passkey
        case magicAuth
        case oauth
        case sso
        case authenticator
        case smsOtp
        case other
        case otherValue(String)
    }
}
