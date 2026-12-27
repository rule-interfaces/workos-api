public import JSON
public import JSON_Macros
public import WorkOS_Types_1

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarDetectionEvidence: Hashable, Sendable, JSON.Coded {
        public var summary: String
        public var control: WorkOS.RadarDetectionEvidence.Control
        public var details: WorkOS.RadarDetectionEvidence.Details
        public var allowedBy: WorkOS.RadarDetectionAllowedBy?

        public init(summary: String, control: WorkOS.RadarDetectionEvidence.Control, details: WorkOS.RadarDetectionEvidence.Details, allowedBy: WorkOS.RadarDetectionAllowedBy? = nil) {
            self.summary = summary
            self.control = control
            self.details = details
            self.allowedBy = allowedBy
        }
    }
}

extension WorkOS.RadarDetectionEvidence.Control {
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

extension WorkOS.RadarDetectionEvidence.Details {
    public static var coder: WorkOS.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && WorkOS.has(json, ["attempts", "window_minutes", "matched_on"]) {
                    return .radarDetectionBruteForceAttackDetails(try WorkOS.RadarDetectionBruteForceAttackDetails.coder.parse(json: json))
                }
                if json.isObject && WorkOS.has(json, ["previous", "distance_km", "speed_km_per_s"]) {
                    return .radarDetectionImpossibleTravelDetails(try WorkOS.RadarDetectionImpossibleTravelDetails.coder.parse(json: json))
                }
                if json.isObject && WorkOS.has(json, ["signals"]) { return .radarDetectionBotDetectionDetails(try WorkOS.RadarDetectionBotDetectionDetails.coder.parse(json: json)) }
                if json.isObject && WorkOS.has(json, ["list_id"]) { return .radarDetectionDomainProtectionsDetails(try WorkOS.RadarDetectionDomainProtectionsDetails.coder.parse(json: json)) }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .radarDetectionRepeatSignUpDetails(try WorkOS.RadarDetectionRepeatSignUpDetails.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .radarDetectionStaleAccountDetails(try WorkOS.RadarDetectionStaleAccountDetails.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject {
                    do throws(JSON.Error) {
                        return .radarDetectionUnrecognizedDeviceDetails(try WorkOS.RadarDetectionUnrecognizedDeviceDetails.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject { return .radarDetectionRestrictionDetails(try WorkOS.RadarDetectionRestrictionDetails.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .radarDetectionBotDetectionDetails(let value): try WorkOS.RadarDetectionBotDetectionDetails.coder.json(value)
                case .radarDetectionBruteForceAttackDetails(let value): try WorkOS.RadarDetectionBruteForceAttackDetails.coder.json(value)
                case .radarDetectionDomainProtectionsDetails(let value): try WorkOS.RadarDetectionDomainProtectionsDetails.coder.json(value)
                case .radarDetectionImpossibleTravelDetails(let value): try WorkOS.RadarDetectionImpossibleTravelDetails.coder.json(value)
                case .radarDetectionRepeatSignUpDetails(let value): try WorkOS.RadarDetectionRepeatSignUpDetails.coder.json(value)
                case .radarDetectionStaleAccountDetails(let value): try WorkOS.RadarDetectionStaleAccountDetails.coder.json(value)
                case .radarDetectionUnrecognizedDeviceDetails(let value): try WorkOS.RadarDetectionUnrecognizedDeviceDetails.coder.json(value)
                case .radarDetectionRestrictionDetails(let value): try WorkOS.RadarDetectionRestrictionDetails.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension WorkOS.RadarDetectionEvidence {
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

extension WorkOS.RadarDetectionEvidence {
    public enum Details: Hashable, Sendable, JSON.Coded {
        indirect case radarDetectionBotDetectionDetails(WorkOS.RadarDetectionBotDetectionDetails)
        indirect case radarDetectionBruteForceAttackDetails(WorkOS.RadarDetectionBruteForceAttackDetails)
        indirect case radarDetectionDomainProtectionsDetails(WorkOS.RadarDetectionDomainProtectionsDetails)
        indirect case radarDetectionImpossibleTravelDetails(WorkOS.RadarDetectionImpossibleTravelDetails)
        indirect case radarDetectionRepeatSignUpDetails(WorkOS.RadarDetectionRepeatSignUpDetails)
        indirect case radarDetectionStaleAccountDetails(WorkOS.RadarDetectionStaleAccountDetails)
        indirect case radarDetectionUnrecognizedDeviceDetails(WorkOS.RadarDetectionUnrecognizedDeviceDetails)
        indirect case radarDetectionRestrictionDetails(WorkOS.RadarDetectionRestrictionDetails)
        case other(JSON)
    }
}
