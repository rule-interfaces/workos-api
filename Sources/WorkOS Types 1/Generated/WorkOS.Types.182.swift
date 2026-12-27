public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarDetectionList: Hashable, Sendable, JSON.Coded {
        public var type: WorkOS.RadarDetectionList.TypeValue
        public var workosManaged: Bool
        public var action: WorkOS.RadarDetectionList.Action?
        public var name: String?

        public init(type: WorkOS.RadarDetectionList.TypeValue, workosManaged: Bool, action: WorkOS.RadarDetectionList.Action? = nil, name: String? = nil) {
            self.type = type
            self.workosManaged = workosManaged
            self.action = action
            self.name = name
        }
    }
}

extension WorkOS.RadarDetectionList.TypeValue {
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

extension WorkOS.RadarDetectionList.Action {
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

extension WorkOS.RadarDetectionList {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension WorkOS.RadarDetectionList {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case allow
        case block
        case challenge
        case log
        case other(String)
    }
}
