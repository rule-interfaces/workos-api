public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarDetectionBruteForceAttackDetails: Hashable, Sendable, JSON.Coded {
        public var attempts: Int64
        public var windowMinutes: Int64
        public var matchedOn: WorkOS.RadarDetectionBruteForceAttackDetails.MatchedOn

        public init(attempts: Int64, windowMinutes: Int64, matchedOn: WorkOS.RadarDetectionBruteForceAttackDetails.MatchedOn) {
            self.attempts = attempts
            self.windowMinutes = windowMinutes
            self.matchedOn = matchedOn
        }
    }
}

extension WorkOS.RadarDetectionBruteForceAttackDetails.MatchedOn {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "device_fingerprint_and_email": .deviceFingerprintAndEmail
            case "ip_and_email": .ipAndEmail
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .deviceFingerprintAndEmail: "device_fingerprint_and_email"
        case .ipAndEmail: "ip_and_email"
        case .other(let value): value
        }
    }
}

extension WorkOS.RadarDetectionBruteForceAttackDetails {
    public enum MatchedOn: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case deviceFingerprintAndEmail
        case ipAndEmail
        case other(String)
    }
}
