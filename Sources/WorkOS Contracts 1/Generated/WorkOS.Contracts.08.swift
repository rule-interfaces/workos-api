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
    public struct Instances: Instances.Interface, Sendable {
        public protocol Interface {
            func list(_ query: WorkOSContracts1.Agents.Instances.Request.ListQuery) async throws(WorkOS.Failure) -> WorkOSContracts1.Agents.Instances.Reply.List
            func get(agentInstanceId: String) async throws(WorkOS.Failure) -> WorkOS.AgentInstance
            func delete(agentInstanceId: String) async throws(WorkOS.Failure)
        }
    }
}

extension WorkOSContracts1.Agents.Instances: HTTP.Interface {}

extension WorkOSContracts1.Agents.Instances.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "agents/instances"
        HTTP.Query.form(WorkOSContracts1.Agents.Instances.Request.ListQuery.self)
    }
}

extension WorkOSContracts1.Agents.Instances.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "agents/instances"
        \.agentInstanceId
    }
}

extension WorkOSContracts1.Agents.Instances.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "agents/instances"
        \.agentInstanceId
    }
}

extension WorkOSContracts1.Agents.Instances {
    public enum Request {}
}

extension WorkOSContracts1.Agents.Instances.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var before: String?
        public var after: String?
        public var limit: Int64?
        public var order: WorkOSContracts1.Agents.Instances.Request.ListQuery.Order?
        public var organizationId: String?
        public var agentBlueprintId: String?

        public init(
            before: String? = nil,
            after: String? = nil,
            limit: Int64? = nil,
            order: WorkOSContracts1.Agents.Instances.Request.ListQuery.Order? = nil,
            organizationId: String? = nil,
            agentBlueprintId: String? = nil
        ) {
            self.before = before
            self.after = after
            self.limit = limit
            self.order = order
            self.organizationId = organizationId
            self.agentBlueprintId = agentBlueprintId
        }
    }
}

extension WorkOSContracts1.Agents.Instances {
    public enum Reply {}
}

extension WorkOSContracts1.Agents.Instances.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var listMetadata: WorkOSContracts1.Agents.Instances.Reply.List.ListMetadata?
        public var data: [WorkOS.AgentInstance]?

        public init(object: String? = nil, listMetadata: WorkOSContracts1.Agents.Instances.Reply.List.ListMetadata? = nil, data: [WorkOS.AgentInstance]? = nil) {
            self.object = object
            self.listMetadata = listMetadata
            self.data = data
        }
    }
}

extension WorkOSContracts1.Agents.Instances.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension WorkOSContracts1.Agents.Instances.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case normal
        case desc
        case asc
    }
}

extension WorkOSContracts1.Agents.Instances.Reply.List {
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
