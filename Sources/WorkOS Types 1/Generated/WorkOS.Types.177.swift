public import JSON
public import JSON_Macros

extension WorkOS {
    public enum RadarDetectionRepeatSignUpDetails: Hashable, Sendable, JSON.Coded {
        indirect case email(WorkOS.RadarDetectionRepeatSignUpDetails.Email)
        indirect case normalizedEmail(WorkOS.RadarDetectionRepeatSignUpDetails.NormalizedEmail)
        case other(JSON)
    }
}

extension WorkOS.RadarDetectionRepeatSignUpDetails.Email.MatchedOn {
    public var description: String { rawValue }
}

extension WorkOS.RadarDetectionRepeatSignUpDetails.Email {
    public enum MatchedOn: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case email
    }
}

extension WorkOS.RadarDetectionRepeatSignUpDetails.NormalizedEmail.MatchedOn {
    public var description: String { rawValue }
}

extension WorkOS.RadarDetectionRepeatSignUpDetails.NormalizedEmail {
    public enum MatchedOn: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case normalizedEmail = "normalized_email"
    }
}

extension WorkOS.RadarDetectionRepeatSignUpDetails {
    public static var coder: WorkOS.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["matched_on"] == .string("email") { return .email(try WorkOS.RadarDetectionRepeatSignUpDetails.Email.coder.parse(json: json)) }
                if json.isObject && json["matched_on"] == .string("normalized_email") { return .normalizedEmail(try WorkOS.RadarDetectionRepeatSignUpDetails.NormalizedEmail.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .email(let value): try WorkOS.RadarDetectionRepeatSignUpDetails.Email.coder.json(value)
                case .normalizedEmail(let value): try WorkOS.RadarDetectionRepeatSignUpDetails.NormalizedEmail.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension WorkOS.RadarDetectionRepeatSignUpDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Email: Hashable, Sendable, JSON.Coded {
        public let matchedOn: WorkOS.RadarDetectionRepeatSignUpDetails.Email.MatchedOn
        public var priorSignUps: Int64
        public var windowDays: Int64

        public init(priorSignUps: Int64, windowDays: Int64) {
            self.priorSignUps = priorSignUps
            self.windowDays = windowDays
            self.matchedOn = .email
        }

        private init(matchedOn: WorkOS.RadarDetectionRepeatSignUpDetails.Email.MatchedOn, priorSignUps: Int64, windowDays: Int64) {
            self.matchedOn = matchedOn
            self.priorSignUps = priorSignUps
            self.windowDays = windowDays
        }
    }
}

extension WorkOS.RadarDetectionRepeatSignUpDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct NormalizedEmail: Hashable, Sendable, JSON.Coded {
        public let matchedOn: WorkOS.RadarDetectionRepeatSignUpDetails.NormalizedEmail.MatchedOn
        public var matchedUserId: String

        public init(matchedUserId: String) {
            self.matchedUserId = matchedUserId
            self.matchedOn = .normalizedEmail
        }

        private init(matchedOn: WorkOS.RadarDetectionRepeatSignUpDetails.NormalizedEmail.MatchedOn, matchedUserId: String) {
            self.matchedOn = matchedOn
            self.matchedUserId = matchedUserId
        }
    }
}
