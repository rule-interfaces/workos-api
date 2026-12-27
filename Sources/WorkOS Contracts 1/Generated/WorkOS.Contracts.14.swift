public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts1.AuditLogs.Actions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Schemas: Schemas.Interface, Sendable {
        public protocol Interface {
            func list(actionName: String, _ query: WorkOSContracts1.AuditLogs.Actions.Schemas.Request.ListQuery) async throws(WorkOS.Failure) -> WorkOSContracts1.AuditLogs.Actions.Schemas.Reply.List
            func create(actionName: String, _ request: WorkOSContracts1.AuditLogs.Actions.Schemas.Request.Create) async throws(WorkOS.Failure) -> WorkOS.AuditLogSchema
        }
    }
}

extension WorkOSContracts1.AuditLogs.Actions.Schemas: HTTP.Interface {}

extension WorkOSContracts1.AuditLogs.Actions.Schemas.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "audit_logs/actions"
        \.actionName
        "schemas"
        HTTP.Query.form(WorkOSContracts1.AuditLogs.Actions.Schemas.Request.ListQuery.self)
    }
}

extension WorkOSContracts1.AuditLogs.Actions.Schemas.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "audit_logs/actions"
        \.actionName
        "schemas"
        HTTP.Body.json(WorkOSContracts1.AuditLogs.Actions.Schemas.Request.Create.self)
    }
}

extension WorkOSContracts1.AuditLogs.Actions.Schemas {
    public enum Request {}
}

extension WorkOSContracts1.AuditLogs.Actions.Schemas.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var before: String?
        public var after: String?
        public var limit: Int64?
        public var order: WorkOSContracts1.AuditLogs.Actions.Schemas.Request.ListQuery.Order?

        public init(before: String? = nil, after: String? = nil, limit: Int64? = nil, order: WorkOSContracts1.AuditLogs.Actions.Schemas.Request.ListQuery.Order? = nil) {
            self.before = before
            self.after = after
            self.limit = limit
            self.order = order
        }
    }
}

extension WorkOSContracts1.AuditLogs.Actions.Schemas.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var targets: [WorkOS.AuditLogSchemaTarget]
        public var actor: WorkOS.AuditLogSchemaActor?
        public var metadata: JSON?

        public init(targets: [WorkOS.AuditLogSchemaTarget], actor: WorkOS.AuditLogSchemaActor? = nil, metadata: JSON? = nil) {
            self.targets = targets
            self.actor = actor
            self.metadata = metadata
        }
    }
}

extension WorkOSContracts1.AuditLogs.Actions.Schemas {
    public enum Reply {}
}

extension WorkOSContracts1.AuditLogs.Actions.Schemas.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var listMetadata: WorkOSContracts1.AuditLogs.Actions.Schemas.Reply.List.ListMetadata?
        public var data: [WorkOS.AuditLogSchema]?

        public init(object: String? = nil, listMetadata: WorkOSContracts1.AuditLogs.Actions.Schemas.Reply.List.ListMetadata? = nil, data: [WorkOS.AuditLogSchema]? = nil) {
            self.object = object
            self.listMetadata = listMetadata
            self.data = data
        }
    }
}

extension WorkOSContracts1.AuditLogs.Actions.Schemas.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension WorkOSContracts1.AuditLogs.Actions.Schemas.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case normal
        case desc
        case asc
    }
}

extension WorkOSContracts1.AuditLogs.Actions.Schemas.Reply.List {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListMetadata: Hashable, Sendable, JSON.Coded {
        public var before: String?
        public var after: String?

        public init(before: String? = nil, after: String? = nil) {
            self.before = before
            self.after = after
        }
    }
}
