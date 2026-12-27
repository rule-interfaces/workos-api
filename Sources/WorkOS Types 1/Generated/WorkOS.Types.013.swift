public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuditLogAction: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.AuditLogAction.Object
        public var name: String
        public var schema: WorkOS.AuditLogSchema
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(name: String, schema: WorkOS.AuditLogSchema, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.name = name
            self.schema = schema
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.object = .auditLogAction
        }

        private init(
            object: WorkOS.AuditLogAction.Object,
            name: String,
            schema: WorkOS.AuditLogSchema,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.object = object
            self.name = name
            self.schema = schema
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension WorkOS.AuditLogAction.Object {
    public var description: String { rawValue }
}

extension WorkOS.AuditLogAction {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case auditLogAction = "audit_log_action"
    }
}
