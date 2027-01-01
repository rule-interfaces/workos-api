public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarDetectionBotDetectionSignal: Hashable, Sendable, JSON.Coded {
        public var signal: WorkOS.RadarDetectionBotDetectionSignal.Signal
        public var action: WorkOS.RadarDetectionBotDetectionSignal.Action?

        public init(signal: WorkOS.RadarDetectionBotDetectionSignal.Signal, action: WorkOS.RadarDetectionBotDetectionSignal.Action? = nil) {
            self.signal = signal
            self.action = action
        }
    }
}

extension WorkOS.RadarDetectionBotDetectionSignal.Signal {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "risky_ip": .riskyIp
            case "anomalous_ip": .anomalousIp
            case "excessive_domain_sign_ups": .excessiveDomainSignUps
            case "suspicious_browser_signals": .suspiciousBrowserSignals
            case "signals_missing": .signalsMissing
            case "signals_forged": .signalsForged
            case "automated_browser": .automatedBrowser
            case "missing_device_fingerprint": .missingDeviceFingerprint
            case "suspicious_email_pattern": .suspiciousEmailPattern
            case "automated_client": .automatedClient
            case "workos_risk_model": .workosRiskModel
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .riskyIp: "risky_ip"
        case .anomalousIp: "anomalous_ip"
        case .excessiveDomainSignUps: "excessive_domain_sign_ups"
        case .suspiciousBrowserSignals: "suspicious_browser_signals"
        case .signalsMissing: "signals_missing"
        case .signalsForged: "signals_forged"
        case .automatedBrowser: "automated_browser"
        case .missingDeviceFingerprint: "missing_device_fingerprint"
        case .suspiciousEmailPattern: "suspicious_email_pattern"
        case .automatedClient: "automated_client"
        case .workosRiskModel: "workos_risk_model"
        case .other(let value): value
        }
    }
}

extension WorkOS.RadarDetectionBotDetectionSignal.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "block": .block
            case "challenge": .challenge
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .block: "block"
        case .challenge: "challenge"
        case .other(let value): value
        }
    }
}

extension WorkOS.RadarDetectionBotDetectionSignal {
    public enum Signal: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case riskyIp
        case anomalousIp
        case excessiveDomainSignUps
        case suspiciousBrowserSignals
        case signalsMissing
        case signalsForged
        case automatedBrowser
        case missingDeviceFingerprint
        case suspiciousEmailPattern
        case automatedClient
        case workosRiskModel
        case other(String)
    }
}

extension WorkOS.RadarDetectionBotDetectionSignal {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case block
        case challenge
        case other(String)
    }
}
