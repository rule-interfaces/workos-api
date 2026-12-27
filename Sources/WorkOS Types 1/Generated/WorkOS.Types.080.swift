public import JSON
public import JSON_Macros

extension WorkOS {
    public enum UpdateAuditLogsRetention: Hashable, Sendable, JSON.Coded {
        indirect case retentionPeriod(WorkOS.UpdateAuditLogsRetention.RetentionPeriod)
        indirect case retentionPeriodInDays(WorkOS.UpdateAuditLogsRetention.RetentionPeriodInDays)
        case other(JSON)
    }
}

extension WorkOS.UpdateAuditLogsRetention.RetentionPeriod.RetentionPeriodValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "1_MONTH": ._1Month
            case "2_MONTHS": ._2Months
            case "3_MONTHS": ._3Months
            case "4_MONTHS": ._4Months
            case "5_MONTHS": ._5Months
            case "6_MONTHS": ._6Months
            case "7_MONTHS": ._7Months
            case "8_MONTHS": ._8Months
            case "9_MONTHS": ._9Months
            case "10_MONTHS": ._10Months
            case "11_MONTHS": ._11Months
            case "1_YEAR": ._1Year
            case "2_YEARS": ._2Years
            case "3_YEARS": ._3Years
            case "4_YEARS": ._4Years
            case "5_YEARS": ._5Years
            case "6_YEARS": ._6Years
            case "7_YEARS": ._7Years
            case "8_YEARS": ._8Years
            case "9_YEARS": ._9Years
            case "10_YEARS": ._10Years
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case ._1Month: "1_MONTH"
        case ._2Months: "2_MONTHS"
        case ._3Months: "3_MONTHS"
        case ._4Months: "4_MONTHS"
        case ._5Months: "5_MONTHS"
        case ._6Months: "6_MONTHS"
        case ._7Months: "7_MONTHS"
        case ._8Months: "8_MONTHS"
        case ._9Months: "9_MONTHS"
        case ._10Months: "10_MONTHS"
        case ._11Months: "11_MONTHS"
        case ._1Year: "1_YEAR"
        case ._2Years: "2_YEARS"
        case ._3Years: "3_YEARS"
        case ._4Years: "4_YEARS"
        case ._5Years: "5_YEARS"
        case ._6Years: "6_YEARS"
        case ._7Years: "7_YEARS"
        case ._8Years: "8_YEARS"
        case ._9Years: "9_YEARS"
        case ._10Years: "10_YEARS"
        case .other(let value): value
        }
    }
}

extension WorkOS.UpdateAuditLogsRetention.RetentionPeriod {
    public enum RetentionPeriodValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case _1Month
        case _2Months
        case _3Months
        case _4Months
        case _5Months
        case _6Months
        case _7Months
        case _8Months
        case _9Months
        case _10Months
        case _11Months
        case _1Year
        case _2Years
        case _3Years
        case _4Years
        case _5Years
        case _6Years
        case _7Years
        case _8Years
        case _9Years
        case _10Years
        case other(String)
    }
}

extension WorkOS.UpdateAuditLogsRetention {
    public static var coder: WorkOS.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && WorkOS.has(json, ["retention_period"]) { return .retentionPeriod(try WorkOS.UpdateAuditLogsRetention.RetentionPeriod.coder.parse(json: json)) }
                if json.isObject && WorkOS.has(json, ["retention_period_in_days"]) { return .retentionPeriodInDays(try WorkOS.UpdateAuditLogsRetention.RetentionPeriodInDays.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .retentionPeriod(let value): try WorkOS.UpdateAuditLogsRetention.RetentionPeriod.coder.json(value)
                case .retentionPeriodInDays(let value): try WorkOS.UpdateAuditLogsRetention.RetentionPeriodInDays.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension WorkOS.UpdateAuditLogsRetention {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetentionPeriod: Hashable, Sendable, JSON.Coded {
        public var retentionPeriod: WorkOS.UpdateAuditLogsRetention.RetentionPeriod.RetentionPeriodValue

        public init(retentionPeriod: WorkOS.UpdateAuditLogsRetention.RetentionPeriod.RetentionPeriodValue) {
            self.retentionPeriod = retentionPeriod
        }
    }
}

extension WorkOS.UpdateAuditLogsRetention {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetentionPeriodInDays: Hashable, Sendable, JSON.Coded {
        public var retentionPeriodInDays: Int64

        public init(retentionPeriodInDays: Int64) {
            self.retentionPeriodInDays = retentionPeriodInDays
        }
    }
}
