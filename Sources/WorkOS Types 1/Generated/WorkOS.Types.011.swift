public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuditLogSchema: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.AuditLogSchema.Object
        public var version: Int64
        public var targets: [WorkOS.AuditLogSchema.Targets]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var actor: WorkOS.AuditLogSchema.Actor?
        public var metadata: JSON?

        public init(
            version: Int64,
            targets: [WorkOS.AuditLogSchema.Targets],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            actor: WorkOS.AuditLogSchema.Actor? = nil,
            metadata: JSON? = nil
        ) {
            self.version = version
            self.targets = targets
            self.createdAt = createdAt
            self.actor = actor
            self.metadata = metadata
            self.object = .auditLogSchema
        }

        private init(
            object: WorkOS.AuditLogSchema.Object,
            version: Int64,
            targets: [WorkOS.AuditLogSchema.Targets],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            actor: WorkOS.AuditLogSchema.Actor?,
            metadata: JSON?
        ) {
            self.object = object
            self.version = version
            self.targets = targets
            self.createdAt = createdAt
            self.actor = actor
            self.metadata = metadata
        }
    }
}

extension WorkOS.AuditLogSchema.Object {
    public var description: String { rawValue }
}

extension WorkOS.AuditLogSchema {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case auditLogSchema = "audit_log_schema"
    }
}

extension WorkOS.AuditLogSchema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Actor: Hashable, Sendable, JSON.Coded {
        public var metadata: JSON

        public init(metadata: JSON) {
            self.metadata = metadata
        }
    }
}

extension WorkOS.AuditLogSchema {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Targets: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var metadata: JSON?

        public init(type: String, metadata: JSON? = nil) {
            self.type = type
            self.metadata = metadata
        }
    }
}
