public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarStandaloneResponse: Hashable, Sendable, JSON.Coded {
        public var verdict: WorkOS.RadarStandaloneResponse.Verdict
        public var reason: String
        public var attemptId: String
        public var control: WorkOS.RadarStandaloneResponse.Control?
        public var blocklistType: WorkOS.RadarStandaloneResponse.BlocklistType?

        public init(
            verdict: WorkOS.RadarStandaloneResponse.Verdict,
            reason: String,
            attemptId: String,
            control: WorkOS.RadarStandaloneResponse.Control? = nil,
            blocklistType: WorkOS.RadarStandaloneResponse.BlocklistType? = nil
        ) {
            self.verdict = verdict
            self.reason = reason
            self.attemptId = attemptId
            self.control = control
            self.blocklistType = blocklistType
        }
    }
}

extension WorkOS.RadarStandaloneResponse.Verdict {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "allow": .allow
            case "block": .block
            case "challenge": .challenge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .allow: "allow"
        case .block: "block"
        case .challenge: "challenge"
        case .other(let value): value
        }
    }
}

extension WorkOS.RadarStandaloneResponse.Control {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "bot_detection": .botDetection
            case "brute_force_attack": .bruteForceAttack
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
        case .impossibleTravel: "impossible_travel"
        case .repeatSignUp: "repeat_sign_up"
        case .staleAccount: "stale_account"
        case .unrecognizedDevice: "unrecognized_device"
        case .restriction: "restriction"
        case .other(let value): value
        }
    }
}

extension WorkOS.RadarStandaloneResponse.BlocklistType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ip_address": .ipAddress
            case "domain": .domain
            case "email": .email
            case "device": .device
            case "user_agent": .userAgent
            case "device_fingerprint": .deviceFingerprint
            case "country": .country
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .ipAddress: "ip_address"
        case .domain: "domain"
        case .email: "email"
        case .device: "device"
        case .userAgent: "user_agent"
        case .deviceFingerprint: "device_fingerprint"
        case .country: "country"
        case .other(let value): value
        }
    }
}

extension WorkOS.RadarStandaloneResponse {
    public enum Verdict: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case block
        case challenge
        case other(String)
    }
}

extension WorkOS.RadarStandaloneResponse {
    public enum Control: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case botDetection
        case bruteForceAttack
        case impossibleTravel
        case repeatSignUp
        case staleAccount
        case unrecognizedDevice
        case restriction
        case other(String)
    }
}

extension WorkOS.RadarStandaloneResponse {
    public enum BlocklistType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case ipAddress
        case domain
        case email
        case device
        case userAgent
        case deviceFingerprint
        case country
        case other(String)
    }
}
