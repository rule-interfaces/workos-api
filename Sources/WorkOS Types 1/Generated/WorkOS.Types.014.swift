public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuditLogEvent: Hashable, Sendable, JSON.Coded {
        public var action: String
        public var actor: WorkOS.AuditLogEventActor
        public var targets: [WorkOS.AuditLogEventTarget]
        public var context: WorkOS.AuditLogEventContext
        public var occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var metadata: [String: WorkOS.AuditLogEvent.Metadata]?
        public var version: Int64?

        public init(
            action: String,
            actor: WorkOS.AuditLogEventActor,
            targets: [WorkOS.AuditLogEventTarget],
            context: WorkOS.AuditLogEventContext,
            occurredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            metadata: [String: WorkOS.AuditLogEvent.Metadata]? = nil,
            version: Int64? = nil
        ) {
            self.action = action
            self.actor = actor
            self.targets = targets
            self.context = context
            self.occurredAt = occurredAt
            self.metadata = metadata
            self.version = version
        }
    }
}

extension WorkOS.AuditLogEvent.Metadata {
    public static var coder: WorkOS.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension WorkOS.AuditLogEvent {
    public enum Metadata: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}
