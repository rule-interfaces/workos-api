import Coder_Macros
public import Form
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts1.AuditLogs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func create(
                _ headers: WorkOSContracts1.AuditLogs.Events.Request.CreateHeaders,
                _ request: WorkOSContracts1.AuditLogs.Events.Request.Create
            ) async throws(WorkOS.Failure) -> WorkOS.AuditLogEventCreateResponse
        }
    }
}

extension WorkOSContracts1.AuditLogs.Events: HTTP.Interface {}

extension WorkOSContracts1.AuditLogs.Events.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "audit_logs/events"
        HTTP.Header.record(WorkOSContracts1.AuditLogs.Events.Request.CreateHeaders.self)
        HTTP.Body.json(WorkOSContracts1.AuditLogs.Events.Request.Create.self)
    }
}

extension WorkOSContracts1.AuditLogs.Events {
    public enum Request {}
}

extension WorkOSContracts1.AuditLogs.Events.Request {
    public struct CreateHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}

extension WorkOSContracts1.AuditLogs.Events.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var organizationId: String
        public var event: WorkOS.AuditLogEvent

        public init(organizationId: String, event: WorkOS.AuditLogEvent) {
            self.organizationId = organizationId
            self.event = event
        }
    }
}

extension WorkOSContracts1.AuditLogs.Events.Request.CreateHeaders {
    public static var names: [String] { ["idempotency-key"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(idempotencyKey: values.idempotencyKey)
    }

    public var values: Values { .init(idempotencyKey: idempotencyKey) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension WorkOSContracts1.AuditLogs.Events.Request.CreateHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        @Named("idempotency-key")
        public var idempotencyKey: String?

        public init(idempotencyKey: String? = nil) {
            self.idempotencyKey = idempotencyKey
        }
    }
}
