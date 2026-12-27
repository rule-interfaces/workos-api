public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuditLogExport: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.AuditLogExport.Object
        public var id: String
        public var state: WorkOS.AuditLogExport.State
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var url: String?

        public init(
            id: String,
            state: WorkOS.AuditLogExport.State,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            url: String? = nil
        ) {
            self.id = id
            self.state = state
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.url = url
            self.object = .auditLogExport
        }

        private init(
            object: WorkOS.AuditLogExport.Object,
            id: String,
            state: WorkOS.AuditLogExport.State,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            url: String?
        ) {
            self.object = object
            self.id = id
            self.state = state
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.url = url
        }
    }
}

extension WorkOS.AuditLogExport.Object {
    public var description: String { rawValue }
}

extension WorkOS.AuditLogExport.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "ready": .ready
            case "error": .error
            case "expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .ready: "ready"
        case .error: "error"
        case .expired: "expired"
        case .other(let value): value
        }
    }
}

extension WorkOS.AuditLogExport {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case auditLogExport = "audit_log_export"
    }
}

extension WorkOS.AuditLogExport {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case ready
        case error
        case expired
        case other(String)
    }
}
