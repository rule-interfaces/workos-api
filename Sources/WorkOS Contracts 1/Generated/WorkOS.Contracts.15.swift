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

extension WorkOSContracts1.AuditLogs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Actions: Actions.Interface, Sendable {
        public protocol Interface {
            var schemas: WorkOSContracts1.AuditLogs.Actions.Schemas { get }
            func list(_ query: WorkOSContracts1.AuditLogs.Actions.Request.ListQuery) async throws(WorkOS.Failure) -> WorkOSContracts1.AuditLogs.Actions.Reply.List
        }
    }
}

extension WorkOSContracts1.AuditLogs.Actions: HTTP.Interface {}

extension WorkOSContracts1.AuditLogs.Actions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "audit_logs/actions"
        HTTP.Query.form(WorkOSContracts1.AuditLogs.Actions.Request.ListQuery.self)
    }
}

extension WorkOSContracts1.AuditLogs.Actions {
    public enum Request {}
}

extension WorkOSContracts1.AuditLogs.Actions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var before: String?
        public var after: String?
        public var limit: Int64?
        public var order: WorkOSContracts1.AuditLogs.Actions.Request.ListQuery.Order?

        public init(before: String? = nil, after: String? = nil, limit: Int64? = nil, order: WorkOSContracts1.AuditLogs.Actions.Request.ListQuery.Order? = nil) {
            self.before = before
            self.after = after
            self.limit = limit
            self.order = order
        }
    }
}

extension WorkOSContracts1.AuditLogs.Actions {
    public enum Reply {}
}

extension WorkOSContracts1.AuditLogs.Actions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var listMetadata: WorkOSContracts1.AuditLogs.Actions.Reply.List.ListMetadata?
        public var data: [WorkOS.AuditLogAction]?

        public init(object: String? = nil, listMetadata: WorkOSContracts1.AuditLogs.Actions.Reply.List.ListMetadata? = nil, data: [WorkOS.AuditLogAction]? = nil) {
            self.object = object
            self.listMetadata = listMetadata
            self.data = data
        }
    }
}

extension WorkOSContracts1.AuditLogs.Actions.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension WorkOSContracts1.AuditLogs.Actions.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case normal
        case desc
        case asc
    }
}

extension WorkOSContracts1.AuditLogs.Actions.Reply.List {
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
