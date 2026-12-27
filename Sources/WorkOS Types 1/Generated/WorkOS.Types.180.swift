public import JSON
public import JSON_Macros

extension WorkOS {
    public enum RadarDetectionRestrictionDetails: Hashable, Sendable, JSON.Coded {
        indirect case list(WorkOS.RadarDetectionRestrictionDetails.List)
        indirect case blockedTld(WorkOS.RadarDetectionRestrictionDetails.BlockedTld)
        indirect case signUp(WorkOS.RadarDetectionRestrictionDetails.SignUp)
        indirect case smsSignIn(WorkOS.RadarDetectionRestrictionDetails.SmsSignIn)
        case other(JSON)
    }
}

extension WorkOS.RadarDetectionRestrictionDetails.List.TypeValue {
    public var description: String { rawValue }
}

extension WorkOS.RadarDetectionRestrictionDetails.List {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension WorkOS.RadarDetectionRestrictionDetails.BlockedTld.TypeValue {
    public var description: String { rawValue }
}

extension WorkOS.RadarDetectionRestrictionDetails.BlockedTld {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case blockedTld = "blocked_tld"
    }
}

extension WorkOS.RadarDetectionRestrictionDetails.SignUp.TypeValue {
    public var description: String { rawValue }
}

extension WorkOS.RadarDetectionRestrictionDetails.SignUp {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case signUp = "sign_up"
    }
}

extension WorkOS.RadarDetectionRestrictionDetails.SmsSignIn.TypeValue {
    public var description: String { rawValue }
}

extension WorkOS.RadarDetectionRestrictionDetails.SmsSignIn.Trigger {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "country_mismatch": .countryMismatch
            case "non_mobile_line": .nonMobileLine
            case "previously_selected": .previouslySelected
            case "unknown_line_type": .unknownLineType
            case "missing_signals": .missingSignals
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .countryMismatch: "country_mismatch"
        case .nonMobileLine: "non_mobile_line"
        case .previouslySelected: "previously_selected"
        case .unknownLineType: "unknown_line_type"
        case .missingSignals: "missing_signals"
        case .other(let value): value
        }
    }
}

extension WorkOS.RadarDetectionRestrictionDetails.SmsSignIn {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case smsSignIn = "sms_sign_in"
    }
}

extension WorkOS.RadarDetectionRestrictionDetails.SmsSignIn {
    public enum Trigger: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case countryMismatch
        case nonMobileLine
        case previouslySelected
        case unknownLineType
        case missingSignals
        case other(String)
    }
}

extension WorkOS.RadarDetectionRestrictionDetails {
    public static var coder: WorkOS.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("list") { return .list(try WorkOS.RadarDetectionRestrictionDetails.List.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("sms_sign_in") { return .smsSignIn(try WorkOS.RadarDetectionRestrictionDetails.SmsSignIn.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("blocked_tld") { return .blockedTld(try WorkOS.RadarDetectionRestrictionDetails.BlockedTld.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("sign_up") { return .signUp(try WorkOS.RadarDetectionRestrictionDetails.SignUp.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .list(let value): try WorkOS.RadarDetectionRestrictionDetails.List.coder.json(value)
                case .blockedTld(let value): try WorkOS.RadarDetectionRestrictionDetails.BlockedTld.coder.json(value)
                case .signUp(let value): try WorkOS.RadarDetectionRestrictionDetails.SignUp.coder.json(value)
                case .smsSignIn(let value): try WorkOS.RadarDetectionRestrictionDetails.SmsSignIn.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension WorkOS.RadarDetectionRestrictionDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public let type: WorkOS.RadarDetectionRestrictionDetails.List.TypeValue
        public var listId: String
        public var list: WorkOS.RadarDetectionList?
        public var entry: String?

        public init(listId: String, list: WorkOS.RadarDetectionList? = nil, entry: String? = nil) {
            self.listId = listId
            self.list = list
            self.entry = entry
            self.type = .list
        }

        private init(type: WorkOS.RadarDetectionRestrictionDetails.List.TypeValue, listId: String, list: WorkOS.RadarDetectionList?, entry: String?) {
            self.type = type
            self.listId = listId
            self.list = list
            self.entry = entry
        }
    }
}

extension WorkOS.RadarDetectionRestrictionDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BlockedTld: Hashable, Sendable, JSON.Coded {
        public let type: WorkOS.RadarDetectionRestrictionDetails.BlockedTld.TypeValue

        public init() {
            self.type = .blockedTld
        }

        private init(type: WorkOS.RadarDetectionRestrictionDetails.BlockedTld.TypeValue) {
            self.type = type
        }
    }
}

extension WorkOS.RadarDetectionRestrictionDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SignUp: Hashable, Sendable, JSON.Coded {
        public let type: WorkOS.RadarDetectionRestrictionDetails.SignUp.TypeValue

        public init() {
            self.type = .signUp
        }

        private init(type: WorkOS.RadarDetectionRestrictionDetails.SignUp.TypeValue) {
            self.type = type
        }
    }
}

extension WorkOS.RadarDetectionRestrictionDetails {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SmsSignIn: Hashable, Sendable, JSON.Coded {
        public let type: WorkOS.RadarDetectionRestrictionDetails.SmsSignIn.TypeValue
        public var trigger: WorkOS.RadarDetectionRestrictionDetails.SmsSignIn.Trigger
        public var phoneCountry: String?
        public var lineType: String?
        public var maskedPhoneNumber: String?

        public init(trigger: WorkOS.RadarDetectionRestrictionDetails.SmsSignIn.Trigger, phoneCountry: String? = nil, lineType: String? = nil, maskedPhoneNumber: String? = nil) {
            self.trigger = trigger
            self.phoneCountry = phoneCountry
            self.lineType = lineType
            self.maskedPhoneNumber = maskedPhoneNumber
            self.type = .smsSignIn
        }

        private init(
            type: WorkOS.RadarDetectionRestrictionDetails.SmsSignIn.TypeValue,
            trigger: WorkOS.RadarDetectionRestrictionDetails.SmsSignIn.Trigger,
            phoneCountry: String?,
            lineType: String?,
            maskedPhoneNumber: String?
        ) {
            self.type = type
            self.trigger = trigger
            self.phoneCountry = phoneCountry
            self.lineType = lineType
            self.maskedPhoneNumber = maskedPhoneNumber
        }
    }
}
