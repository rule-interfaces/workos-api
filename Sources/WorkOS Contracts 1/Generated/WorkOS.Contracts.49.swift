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

extension WorkOSContracts1.Connect {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Applications: Applications.Interface, Sendable {
        public protocol Interface {
            var clientSecrets: WorkOSContracts1.Connect.Applications.ClientSecrets { get }
            func list(_ query: WorkOSContracts1.Connect.Applications.Request.ListQuery) async throws(WorkOS.Failure) -> WorkOS.ConnectApplicationList
            func create(_ request: WorkOSContracts1.Connect.Applications.Request.CreateBody) async throws(WorkOS.Failure) -> WorkOS.ConnectApplication
            func get(id: String) async throws(WorkOS.Failure) -> WorkOS.ConnectApplication
            func update(id: String, _ request: WorkOSContracts1.Connect.Applications.Request.Update) async throws(WorkOS.Failure) -> WorkOS.ConnectApplication
            func delete(id: String) async throws(WorkOS.Failure)
        }
    }
}

extension WorkOSContracts1.Connect.Applications: HTTP.Interface {}

extension WorkOSContracts1.Connect.Applications.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "connect/applications"
        HTTP.Query.form(WorkOSContracts1.Connect.Applications.Request.ListQuery.self)
    }
}

extension WorkOSContracts1.Connect.Applications.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "connect/applications"
        HTTP.Body.json(WorkOSContracts1.Connect.Applications.Request.CreateBody.self)
    }
}

extension WorkOSContracts1.Connect.Applications.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "connect/applications"
        \.id
    }
}

extension WorkOSContracts1.Connect.Applications.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "connect/applications"
        \.id
        HTTP.Body.json(WorkOSContracts1.Connect.Applications.Request.Update.self)
    }
}

extension WorkOSContracts1.Connect.Applications.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "connect/applications"
        \.id
    }
}

extension WorkOSContracts1.Connect.Applications {
    public enum Request {}
}

extension WorkOSContracts1.Connect.Applications.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var before: String?
        public var after: String?
        public var limit: Int64?
        public var order: WorkOSContracts1.Connect.Applications.Request.ListQuery.Order?
        public var registrationTypes: WorkOS.Joined<WorkOSContracts1.Connect.Applications.Request.ListQuery.RegistrationTypes>?
        public var organizationId: String?

        public init(
            before: String? = nil,
            after: String? = nil,
            limit: Int64? = nil,
            order: WorkOSContracts1.Connect.Applications.Request.ListQuery.Order? = nil,
            registrationTypes: WorkOS.Joined<WorkOSContracts1.Connect.Applications.Request.ListQuery.RegistrationTypes>? = nil,
            organizationId: String? = nil
        ) {
            self.before = before
            self.after = after
            self.limit = limit
            self.order = order
            self.registrationTypes = registrationTypes
            self.organizationId = organizationId
        }
    }
}

extension WorkOSContracts1.Connect.Applications.Request {
    public enum CreateBody: Hashable, Sendable, JSON.Coded {
        indirect case createOAuthApplication(WorkOS.CreateOAuthApplication)
        indirect case createM2MApplication(WorkOS.CreateM2MApplication)
        case other(JSON)
    }
}

extension WorkOSContracts1.Connect.Applications.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?
        public var scopes: [String]?
        public var redirectUris: [WorkOS.RedirectUriInput]?
        public var corsOrigins: [String]?

        public init(name: String? = nil, description: String? = nil, scopes: [String]? = nil, redirectUris: [WorkOS.RedirectUriInput]? = nil, corsOrigins: [String]? = nil) {
            self.name = name
            self.description = description
            self.scopes = scopes
            self.redirectUris = redirectUris
            self.corsOrigins = corsOrigins
        }
    }
}

extension WorkOSContracts1.Connect.Applications.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension WorkOSContracts1.Connect.Applications.Request.ListQuery.RegistrationTypes {
    public var description: String { rawValue }
}

extension WorkOSContracts1.Connect.Applications.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case normal
        case desc
        case asc
    }
}

extension WorkOSContracts1.Connect.Applications.Request.ListQuery {
    public enum RegistrationTypes: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case dynamic
        case authenticated
    }
}

extension WorkOSContracts1.Connect.Applications.Request.CreateBody {
    public static var coder: WorkOS.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["application_type"] == .string("oauth") { return .createOAuthApplication(try WorkOS.CreateOAuthApplication.coder.parse(json: json)) }
                if json.isObject && json["application_type"] == .string("m2m") { return .createM2MApplication(try WorkOS.CreateM2MApplication.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createOAuthApplication(let value): try WorkOS.CreateOAuthApplication.coder.json(value)
                case .createM2MApplication(let value): try WorkOS.CreateM2MApplication.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
