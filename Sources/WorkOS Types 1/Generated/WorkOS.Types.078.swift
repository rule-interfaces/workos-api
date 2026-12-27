public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuditLogConfiguration: Hashable, Sendable, JSON.Coded {
        public var organizationId: String
        public var retentionPeriodInDays: Int64
        public var state: WorkOS.AuditLogConfiguration.State
        public var logStream: WorkOS.AuditLogConfiguration.LogStream?

        public init(organizationId: String, retentionPeriodInDays: Int64, state: WorkOS.AuditLogConfiguration.State, logStream: WorkOS.AuditLogConfiguration.LogStream? = nil) {
            self.organizationId = organizationId
            self.retentionPeriodInDays = retentionPeriodInDays
            self.state = state
            self.logStream = logStream
        }
    }
}

extension WorkOS.AuditLogConfiguration.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension WorkOS.AuditLogConfiguration.LogStream.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AzureSentinel": .azureSentinel
            case "Datadog": .datadog
            case "GenericHttps": .genericHttps
            case "GoogleCloudStorage": .googleCloudStorage
            case "S3": .s3
            case "Snowflake": .snowflake
            case "Splunk": .splunk
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .azureSentinel: "AzureSentinel"
        case .datadog: "Datadog"
        case .genericHttps: "GenericHttps"
        case .googleCloudStorage: "GoogleCloudStorage"
        case .s3: "S3"
        case .snowflake: "Snowflake"
        case .splunk: "Splunk"
        case .other(let value): value
        }
    }
}

extension WorkOS.AuditLogConfiguration.LogStream.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "error": .error
            case "invalid": .invalid
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .error: "error"
        case .invalid: "invalid"
        case .other(let value): value
        }
    }
}

extension WorkOS.AuditLogConfiguration.LogStream {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case azureSentinel
        case datadog
        case genericHttps
        case googleCloudStorage
        case s3
        case snowflake
        case splunk
        case other(String)
    }
}

extension WorkOS.AuditLogConfiguration.LogStream {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case error
        case invalid
        case other(String)
    }
}

extension WorkOS.AuditLogConfiguration {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case disabled
        case other(String)
    }
}

extension WorkOS.AuditLogConfiguration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogStream: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: WorkOS.AuditLogConfiguration.LogStream.TypeValue
        public var state: WorkOS.AuditLogConfiguration.LogStream.State
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var lastSyncedAt: String?

        public init(
            id: String,
            type: WorkOS.AuditLogConfiguration.LogStream.TypeValue,
            state: WorkOS.AuditLogConfiguration.LogStream.State,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lastSyncedAt: String? = nil
        ) {
            self.id = id
            self.type = type
            self.state = state
            self.createdAt = createdAt
            self.lastSyncedAt = lastSyncedAt
        }
    }
}
