public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarDetectionBotDetectionDetails: Hashable, Sendable, JSON.Coded {
        public var signals: [WorkOS.RadarDetectionBotDetectionSignal]
        public var decidedBy: WorkOS.RadarDetectionBotDetectionDetails.DecidedBy?
        public var ipRisk: [WorkOS.RadarDetectionBotDetectionDetails.IpRisk]?
        public var emailPattern: [WorkOS.RadarDetectionBotDetectionDetails.EmailPattern]?
        public var browserSignals: [WorkOS.RadarDetectionBotDetectionDetails.BrowserSignals]?
        public var ipSignUps: WorkOS.RadarDetectionIpSignUps?
        public var domainSignUps: WorkOS.RadarDetectionDomainSignUps?

        public init(
            signals: [WorkOS.RadarDetectionBotDetectionSignal],
            decidedBy: WorkOS.RadarDetectionBotDetectionDetails.DecidedBy? = nil,
            ipRisk: [WorkOS.RadarDetectionBotDetectionDetails.IpRisk]? = nil,
            emailPattern: [WorkOS.RadarDetectionBotDetectionDetails.EmailPattern]? = nil,
            browserSignals: [WorkOS.RadarDetectionBotDetectionDetails.BrowserSignals]? = nil,
            ipSignUps: WorkOS.RadarDetectionIpSignUps? = nil,
            domainSignUps: WorkOS.RadarDetectionDomainSignUps? = nil
        ) {
            self.signals = signals
            self.decidedBy = decidedBy
            self.ipRisk = ipRisk
            self.emailPattern = emailPattern
            self.browserSignals = browserSignals
            self.ipSignUps = ipSignUps
            self.domainSignUps = domainSignUps
        }
    }
}

extension WorkOS.RadarDetectionBotDetectionDetails.DecidedBy {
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

extension WorkOS.RadarDetectionBotDetectionDetails.IpRisk {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "abuser": .abuser
            case "anonymous": .anonymous
            case "vpn": .vpn
            case "tor": .tor
            case "proxy": .proxy
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .abuser: "abuser"
        case .anonymous: "anonymous"
        case .vpn: "vpn"
        case .tor: "tor"
        case .proxy: "proxy"
        case .other(let value): value
        }
    }
}

extension WorkOS.RadarDetectionBotDetectionDetails.EmailPattern {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "generated_looking": .generatedLooking
            case "repeated_format": .repeatedFormat
            case "suspicious_domain": .suspiciousDomain
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .generatedLooking: "generated_looking"
        case .repeatedFormat: "repeated_format"
        case .suspiciousDomain: "suspicious_domain"
        case .other(let value): value
        }
    }
}

extension WorkOS.RadarDetectionBotDetectionDetails.BrowserSignals {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "automation_framework": .automationFramework
            case "headless_browser": .headlessBrowser
            case "tampered_signals": .tamperedSignals
            case "inconsistent_hardware": .inconsistentHardware
            case "missing_signals": .missingSignals
            case "missing_expected_signals": .missingExpectedSignals
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .automationFramework: "automation_framework"
        case .headlessBrowser: "headless_browser"
        case .tamperedSignals: "tampered_signals"
        case .inconsistentHardware: "inconsistent_hardware"
        case .missingSignals: "missing_signals"
        case .missingExpectedSignals: "missing_expected_signals"
        case .other(let value): value
        }
    }
}

extension WorkOS.RadarDetectionBotDetectionDetails {
    public enum DecidedBy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension WorkOS.RadarDetectionBotDetectionDetails {
    public enum IpRisk: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case abuser
        case anonymous
        case vpn
        case tor
        case proxy
        case other(String)
    }
}

extension WorkOS.RadarDetectionBotDetectionDetails {
    public enum EmailPattern: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case generatedLooking
        case repeatedFormat
        case suspiciousDomain
        case other(String)
    }
}

extension WorkOS.RadarDetectionBotDetectionDetails {
    public enum BrowserSignals: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case automationFramework
        case headlessBrowser
        case tamperedSignals
        case inconsistentHardware
        case missingSignals
        case missingExpectedSignals
        case other(String)
    }
}
