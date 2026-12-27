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
    public struct Sessions: Sessions.Interface, Sendable {
        public protocol Interface {
            func list(_ query: WorkOSContracts1.Agents.Sessions.Request.ListQuery) async throws(WorkOS.Failure) -> WorkOSContracts1.Agents.Sessions.Reply.List
            func get(agentInstanceSessionId: String) async throws(WorkOS.Failure) -> WorkOS.AgentInstanceSession
            func revoke(agentInstanceSessionId: String) async throws(WorkOS.Failure) -> WorkOS.AgentInstanceSession
        }
    }
}

extension WorkOSContracts1.Agents.Sessions: HTTP.Interface {}

extension WorkOSContracts1.Agents.Sessions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "agents/sessions"
        HTTP.Query.form(WorkOSContracts1.Agents.Sessions.Request.ListQuery.self)
    }
}

extension WorkOSContracts1.Agents.Sessions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "agents/sessions"
        \.agentInstanceSessionId
    }
}

extension WorkOSContracts1.Agents.Sessions.Revoke: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "agents/sessions"
        \.agentInstanceSessionId
        "revoke"
    }
}

extension WorkOSContracts1.Agents.Sessions {
    public enum Request {}
}

extension WorkOSContracts1.Agents.Sessions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var before: String?
        public var after: String?
        public var limit: Int64?
        public var order: WorkOSContracts1.Agents.Sessions.Request.ListQuery.Order?
        public var organizationId: String?
        public var agentBlueprintId: String?
        public var agentInstanceId: String?

        public init(
            before: String? = nil,
            after: String? = nil,
            limit: Int64? = nil,
            order: WorkOSContracts1.Agents.Sessions.Request.ListQuery.Order? = nil,
            organizationId: String? = nil,
            agentBlueprintId: String? = nil,
            agentInstanceId: String? = nil
        ) {
            self.before = before
            self.after = after
            self.limit = limit
            self.order = order
            self.organizationId = organizationId
            self.agentBlueprintId = agentBlueprintId
            self.agentInstanceId = agentInstanceId
        }
    }
}

extension WorkOSContracts1.Agents.Sessions {
    public enum Reply {}
}

extension WorkOSContracts1.Agents.Sessions.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var listMetadata: WorkOSContracts1.Agents.Sessions.Reply.List.ListMetadata?
        public var data: [WorkOS.AgentInstanceSession]?

        public init(object: String? = nil, listMetadata: WorkOSContracts1.Agents.Sessions.Reply.List.ListMetadata? = nil, data: [WorkOS.AgentInstanceSession]? = nil) {
            self.object = object
            self.listMetadata = listMetadata
            self.data = data
        }
    }
}

extension WorkOSContracts1.Agents.Sessions.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension WorkOSContracts1.Agents.Sessions.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case normal
        case desc
        case asc
    }
}

extension WorkOSContracts1.Agents.Sessions.Reply.List {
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
