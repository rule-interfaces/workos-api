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

extension WorkOSContracts1.Agents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Registrations: Registrations.Interface, Sendable {
        public protocol Interface {
            func list(_ query: WorkOSContracts1.Agents.Registrations.Request.ListQuery) async throws(WorkOS.Failure) -> WorkOSContracts1.Agents.Registrations.Reply.List
            func get(id: String) async throws(WorkOS.Failure) -> WorkOS.AgentRegistration
            func revoke(id: String) async throws(WorkOS.Failure) -> WorkOS.AgentRegistration
        }
    }
}

extension WorkOSContracts1.Agents.Registrations: HTTP.Interface {}

extension WorkOSContracts1.Agents.Registrations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "agents/registrations"
        HTTP.Query.form(WorkOSContracts1.Agents.Registrations.Request.ListQuery.self)
    }
}

extension WorkOSContracts1.Agents.Registrations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "agents/registrations"
        \.id
    }
}

extension WorkOSContracts1.Agents.Registrations.Revoke: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "agents/registrations"
        \.id
        "revoke"
    }
}

extension WorkOSContracts1.Agents.Registrations {
    public enum Request {}
}

extension WorkOSContracts1.Agents.Registrations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var before: String?
        public var after: String?
        public var limit: Int64?
        public var order: WorkOSContracts1.Agents.Registrations.Request.ListQuery.Order?
        public var userId: String?
        public var organizationId: String?

        public init(
            before: String? = nil,
            after: String? = nil,
            limit: Int64? = nil,
            order: WorkOSContracts1.Agents.Registrations.Request.ListQuery.Order? = nil,
            userId: String? = nil,
            organizationId: String? = nil
        ) {
            self.before = before
            self.after = after
            self.limit = limit
            self.order = order
            self.userId = userId
            self.organizationId = organizationId
        }
    }
}

extension WorkOSContracts1.Agents.Registrations {
    public enum Reply {}
}

extension WorkOSContracts1.Agents.Registrations.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var listMetadata: WorkOSContracts1.Agents.Registrations.Reply.List.ListMetadata?
        public var data: [WorkOS.AgentRegistration]?

        public init(object: String? = nil, listMetadata: WorkOSContracts1.Agents.Registrations.Reply.List.ListMetadata? = nil, data: [WorkOS.AgentRegistration]? = nil) {
            self.object = object
            self.listMetadata = listMetadata
            self.data = data
        }
    }
}

extension WorkOSContracts1.Agents.Registrations.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension WorkOSContracts1.Agents.Registrations.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case normal
        case desc
        case asc
    }
}

extension WorkOSContracts1.Agents.Registrations.Reply.List {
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
