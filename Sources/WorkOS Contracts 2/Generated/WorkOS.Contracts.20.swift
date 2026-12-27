public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts2.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ApiKeys: ApiKeys.Interface, Sendable {
        public protocol Interface {
            func list(id: String, _ query: WorkOSContracts2.Organizations.ApiKeys.Request.ListQuery) async throws(WorkOS.Failure) -> WorkOS.OrganizationApiKeyList
            func create(id: String, _ request: WorkOSContracts2.Organizations.ApiKeys.Request.Create) async throws(WorkOS.Failure) -> WorkOS.OrganizationApiKeyWithValue
        }
    }
}

extension WorkOSContracts2.Organizations.ApiKeys: HTTP.Interface {}

extension WorkOSContracts2.Organizations.ApiKeys.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("organizations/external_id/{}")
        "organizations"
        \.id
        "api_keys"
        HTTP.Query.form(WorkOSContracts2.Organizations.ApiKeys.Request.ListQuery.self)
    }
}

extension WorkOSContracts2.Organizations.ApiKeys.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "organizations"
        \.id
        "api_keys"
        HTTP.Body.json(WorkOSContracts2.Organizations.ApiKeys.Request.Create.self)
    }
}

extension WorkOSContracts2.Organizations.ApiKeys {
    public enum Request {}
}

extension WorkOSContracts2.Organizations.ApiKeys.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var before: String?
        public var after: String?
        public var limit: Int64?
        public var order: WorkOSContracts2.Organizations.ApiKeys.Request.ListQuery.Order?

        public init(before: String? = nil, after: String? = nil, limit: Int64? = nil, order: WorkOSContracts2.Organizations.ApiKeys.Request.ListQuery.Order? = nil) {
            self.before = before
            self.after = after
            self.limit = limit
            self.order = order
        }
    }
}

extension WorkOSContracts2.Organizations.ApiKeys.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var permissions: [String]?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(name: String, permissions: [String]? = nil, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.name = name
            self.permissions = permissions
            self.expiresAt = expiresAt
        }
    }
}

extension WorkOSContracts2.Organizations.ApiKeys.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension WorkOSContracts2.Organizations.ApiKeys.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case normal
        case desc
        case asc
    }
}
