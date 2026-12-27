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

extension WorkOSContracts2.ProtectedResources {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Indicators: Indicators.Interface, Sendable {
        public protocol Interface {
            func list(id: String, _ query: WorkOSContracts2.ProtectedResources.Indicators.Request.ListQuery) async throws(WorkOS.Failure) -> WorkOSContracts2.ProtectedResources.Indicators.Reply.List
            func replace(id: String, indicatorId: String) async throws(WorkOS.Failure)
            func delete(id: String, indicatorId: String) async throws(WorkOS.Failure)
        }
    }
}

extension WorkOSContracts2.ProtectedResources.Indicators: HTTP.Interface {}

extension WorkOSContracts2.ProtectedResources.Indicators.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "protected_resources"
        \.id
        "indicators"
        HTTP.Query.form(WorkOSContracts2.ProtectedResources.Indicators.Request.ListQuery.self)
    }
}

extension WorkOSContracts2.ProtectedResources.Indicators.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "protected_resources"
        \.id
        "indicators"
        \.indicatorId
    }
}

extension WorkOSContracts2.ProtectedResources.Indicators.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "protected_resources"
        \.id
        "indicators"
        \.indicatorId
    }
}

extension WorkOSContracts2.ProtectedResources.Indicators {
    public enum Request {}
}

extension WorkOSContracts2.ProtectedResources.Indicators.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var before: String?
        public var after: String?
        public var limit: Int64?
        public var order: WorkOSContracts2.ProtectedResources.Indicators.Request.ListQuery.Order?

        public init(before: String? = nil, after: String? = nil, limit: Int64? = nil, order: WorkOSContracts2.ProtectedResources.Indicators.Request.ListQuery.Order? = nil) {
            self.before = before
            self.after = after
            self.limit = limit
            self.order = order
        }
    }
}

extension WorkOSContracts2.ProtectedResources.Indicators {
    public enum Reply {}
}

extension WorkOSContracts2.ProtectedResources.Indicators.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var listMetadata: WorkOSContracts2.ProtectedResources.Indicators.Reply.List.ListMetadata?
        public var data: [WorkOS.AuthkitOauthResource]?

        public init(object: String? = nil, listMetadata: WorkOSContracts2.ProtectedResources.Indicators.Reply.List.ListMetadata? = nil, data: [WorkOS.AuthkitOauthResource]? = nil) {
            self.object = object
            self.listMetadata = listMetadata
            self.data = data
        }
    }
}

extension WorkOSContracts2.ProtectedResources.Indicators.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension WorkOSContracts2.ProtectedResources.Indicators.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case normal
        case desc
        case asc
    }
}

extension WorkOSContracts2.ProtectedResources.Indicators.Reply.List {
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
