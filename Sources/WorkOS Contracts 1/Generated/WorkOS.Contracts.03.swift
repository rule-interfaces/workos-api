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
    public struct Blueprints: Blueprints.Interface, Sendable {
        public protocol Interface {
            var tokens: WorkOSContracts1.Agents.Blueprints.Tokens { get }
            func list(_ query: WorkOSContracts1.Agents.Blueprints.Request.ListQuery) async throws(WorkOS.Failure) -> WorkOSContracts1.Agents.Blueprints.Reply.List
            func create(_ request: WorkOSContracts1.Agents.Blueprints.Request.Create) async throws(WorkOS.Failure) -> WorkOS.AgentBlueprint
            func get(agentBlueprintId: String) async throws(WorkOS.Failure) -> WorkOS.AgentBlueprint
            func update(agentBlueprintId: String, _ request: WorkOSContracts1.Agents.Blueprints.Request.Update) async throws(WorkOS.Failure) -> WorkOS.AgentBlueprint
            func delete(agentBlueprintId: String) async throws(WorkOS.Failure)
        }
    }
}

extension WorkOSContracts1.Agents.Blueprints: HTTP.Interface {}

extension WorkOSContracts1.Agents.Blueprints.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "agents/blueprints"
        HTTP.Query.form(WorkOSContracts1.Agents.Blueprints.Request.ListQuery.self)
    }
}

extension WorkOSContracts1.Agents.Blueprints.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "agents/blueprints"
        HTTP.Body.json(WorkOSContracts1.Agents.Blueprints.Request.Create.self)
    }
}

extension WorkOSContracts1.Agents.Blueprints.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "agents/blueprints"
        \.agentBlueprintId
    }
}

extension WorkOSContracts1.Agents.Blueprints.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "agents/blueprints"
        \.agentBlueprintId
        HTTP.Body.json(WorkOSContracts1.Agents.Blueprints.Request.Update.self)
    }
}

extension WorkOSContracts1.Agents.Blueprints.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "agents/blueprints"
        \.agentBlueprintId
    }
}

extension WorkOSContracts1.Agents.Blueprints {
    public enum Request {}
}

extension WorkOSContracts1.Agents.Blueprints.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var before: String?
        public var after: String?
        public var limit: Int64?
        public var order: WorkOSContracts1.Agents.Blueprints.Request.ListQuery.Order?

        public init(before: String? = nil, after: String? = nil, limit: Int64? = nil, order: WorkOSContracts1.Agents.Blueprints.Request.ListQuery.Order? = nil) {
            self.before = before
            self.after = after
            self.limit = limit
            self.order = order
        }
    }
}

extension WorkOSContracts1.Agents.Blueprints.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var permissionsEnforcement: WorkOSContracts1.Agents.Blueprints.Request.Create.PermissionsEnforcement?
        public var allowedAuthMethods: [WorkOSContracts1.Agents.Blueprints.Request.Create.AllowedAuthMethods]?
        public var permissions: [WorkOSContracts1.Agents.Blueprints.Request.Create.Permissions]?
        public var connectors: [WorkOSContracts1.Agents.Blueprints.Request.Create.Connectors]?
        public var invocableBy: WorkOSContracts1.Agents.Blueprints.Request.Create.InvocableBy?
        public var invocableAs: WorkOSContracts1.Agents.Blueprints.Request.Create.InvocableAs?
        public var sessionSettings: WorkOSContracts1.Agents.Blueprints.Request.Create.SessionSettings?

        public init(
            name: String,
            description: String? = nil,
            permissionsEnforcement: WorkOSContracts1.Agents.Blueprints.Request.Create.PermissionsEnforcement? = nil,
            allowedAuthMethods: [WorkOSContracts1.Agents.Blueprints.Request.Create.AllowedAuthMethods]? = nil,
            permissions: [WorkOSContracts1.Agents.Blueprints.Request.Create.Permissions]? = nil,
            connectors: [WorkOSContracts1.Agents.Blueprints.Request.Create.Connectors]? = nil,
            invocableBy: WorkOSContracts1.Agents.Blueprints.Request.Create.InvocableBy? = nil,
            invocableAs: WorkOSContracts1.Agents.Blueprints.Request.Create.InvocableAs? = nil,
            sessionSettings: WorkOSContracts1.Agents.Blueprints.Request.Create.SessionSettings? = nil
        ) {
            self.name = name
            self.description = description
            self.permissionsEnforcement = permissionsEnforcement
            self.allowedAuthMethods = allowedAuthMethods
            self.permissions = permissions
            self.connectors = connectors
            self.invocableBy = invocableBy
            self.invocableAs = invocableAs
            self.sessionSettings = sessionSettings
        }
    }
}

extension WorkOSContracts1.Agents.Blueprints.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?
        public var permissionsEnforcement: WorkOSContracts1.Agents.Blueprints.Request.Update.PermissionsEnforcement?
        public var allowedAuthMethods: [WorkOSContracts1.Agents.Blueprints.Request.Update.AllowedAuthMethods]?
        public var revokeExistingGrants: Bool?
        public var permissions: [WorkOSContracts1.Agents.Blueprints.Request.Update.Permissions]?
        public var connectors: [WorkOSContracts1.Agents.Blueprints.Request.Update.Connectors]?
        public var invocableBy: WorkOSContracts1.Agents.Blueprints.Request.Update.InvocableBy?
        public var invocableAs: WorkOSContracts1.Agents.Blueprints.Request.Update.InvocableAs?
        public var sessionSettings: WorkOSContracts1.Agents.Blueprints.Request.Update.SessionSettings?

        public init(
            name: String? = nil,
            description: String? = nil,
            permissionsEnforcement: WorkOSContracts1.Agents.Blueprints.Request.Update.PermissionsEnforcement? = nil,
            allowedAuthMethods: [WorkOSContracts1.Agents.Blueprints.Request.Update.AllowedAuthMethods]? = nil,
            revokeExistingGrants: Bool? = nil,
            permissions: [WorkOSContracts1.Agents.Blueprints.Request.Update.Permissions]? = nil,
            connectors: [WorkOSContracts1.Agents.Blueprints.Request.Update.Connectors]? = nil,
            invocableBy: WorkOSContracts1.Agents.Blueprints.Request.Update.InvocableBy? = nil,
            invocableAs: WorkOSContracts1.Agents.Blueprints.Request.Update.InvocableAs? = nil,
            sessionSettings: WorkOSContracts1.Agents.Blueprints.Request.Update.SessionSettings? = nil
        ) {
            self.name = name
            self.description = description
            self.permissionsEnforcement = permissionsEnforcement
            self.allowedAuthMethods = allowedAuthMethods
            self.revokeExistingGrants = revokeExistingGrants
            self.permissions = permissions
            self.connectors = connectors
            self.invocableBy = invocableBy
            self.invocableAs = invocableAs
            self.sessionSettings = sessionSettings
        }
    }
}

extension WorkOSContracts1.Agents.Blueprints {
    public enum Reply {}
}

extension WorkOSContracts1.Agents.Blueprints.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var listMetadata: WorkOSContracts1.Agents.Blueprints.Reply.List.ListMetadata?
        public var data: [WorkOS.AgentBlueprint]?

        public init(object: String? = nil, listMetadata: WorkOSContracts1.Agents.Blueprints.Reply.List.ListMetadata? = nil, data: [WorkOS.AgentBlueprint]? = nil) {
            self.object = object
            self.listMetadata = listMetadata
            self.data = data
        }
    }
}

extension WorkOSContracts1.Agents.Blueprints.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension WorkOSContracts1.Agents.Blueprints.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case normal
        case desc
        case asc
    }
}

extension WorkOSContracts1.Agents.Blueprints.Reply.List {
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

extension WorkOSContracts1.Agents.Blueprints.Request.Create.PermissionsEnforcement {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "rbac": .rbac
            case "static": .`static`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rbac: "rbac"
        case .`static`: "static"
        case .other(let value): value
        }
    }
}

extension WorkOSContracts1.Agents.Blueprints.Request.Create.AllowedAuthMethods {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api_key": .apiKey
            case "mcp": .mcp
            case "ema": .ema
            case "agent_registration": .agentRegistration
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .apiKey: "api_key"
        case .mcp: "mcp"
        case .ema: "ema"
        case .agentRegistration: "agent_registration"
        case .other(let value): value
        }
    }
}

extension WorkOSContracts1.Agents.Blueprints.Request.Create.Permissions.Object.InstanceTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "delegated": .delegated
            case "autonomous": .autonomous
            case "anonymous": .anonymous
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .delegated: "delegated"
        case .autonomous: "autonomous"
        case .anonymous: "anonymous"
        case .other(let value): value
        }
    }
}

extension WorkOSContracts1.Agents.Blueprints.Request.Create.Permissions.Object {
    public enum InstanceTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case delegated
        case autonomous
        case anonymous
        case other(String)
    }
}

extension WorkOSContracts1.Agents.Blueprints.Request.Create.Permissions {
    public static var coder: WorkOS.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && WorkOS.has(json, ["slug", "instance_types"]) { return .object(try WorkOSContracts1.Agents.Blueprints.Request.Create.Permissions.Object.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try WorkOSContracts1.Agents.Blueprints.Request.Create.Permissions.Object.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension WorkOSContracts1.Agents.Blueprints.Request.Create.Permissions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var slug: String
        public var instanceTypes: [WorkOSContracts1.Agents.Blueprints.Request.Create.Permissions.Object.InstanceTypes]

        public init(slug: String, instanceTypes: [WorkOSContracts1.Agents.Blueprints.Request.Create.Permissions.Object.InstanceTypes]) {
            self.slug = slug
            self.instanceTypes = instanceTypes
        }
    }
}

extension WorkOSContracts1.Agents.Blueprints.Request.Create.Connectors.ConnectionOwner {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .organization: "organization"
        case .other(let value): value
        }
    }
}

extension WorkOSContracts1.Agents.Blueprints.Request.Create.Connectors {
    public enum ConnectionOwner: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case organization
        case other(String)
    }
}

extension WorkOSContracts1.Agents.Blueprints.Request.Create.InvocableAs.InstanceTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "delegated": .delegated
            case "autonomous": .autonomous
            case "anonymous": .anonymous
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .delegated: "delegated"
        case .autonomous: "autonomous"
        case .anonymous: "anonymous"
        case .other(let value): value
        }
    }
}

extension WorkOSContracts1.Agents.Blueprints.Request.Create.InvocableAs {
    public enum InstanceTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case delegated
        case autonomous
        case anonymous
        case other(String)
    }
}

extension WorkOSContracts1.Agents.Blueprints.Request.Create {
    public enum PermissionsEnforcement: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rbac
        case `static`
        case other(String)
    }
}

extension WorkOSContracts1.Agents.Blueprints.Request.Create {
    public enum AllowedAuthMethods: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case apiKey
        case mcp
        case ema
        case agentRegistration
        case other(String)
    }
}

extension WorkOSContracts1.Agents.Blueprints.Request.Create {
    public enum Permissions: Hashable, Sendable, JSON.Coded {
        indirect case object(WorkOSContracts1.Agents.Blueprints.Request.Create.Permissions.Object)
        indirect case text(String)
        case other(JSON)
    }
}

extension WorkOSContracts1.Agents.Blueprints.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Connectors: Hashable, Sendable, JSON.Coded {
        public var slug: String
        public var connectionOwner: WorkOSContracts1.Agents.Blueprints.Request.Create.Connectors.ConnectionOwner

        public init(slug: String, connectionOwner: WorkOSContracts1.Agents.Blueprints.Request.Create.Connectors.ConnectionOwner) {
            self.slug = slug
            self.connectionOwner = connectionOwner
        }
    }
}

extension WorkOSContracts1.Agents.Blueprints.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvocableBy: Hashable, Sendable, JSON.Coded {
        public var roleSlugs: [String]?
        public var organizationIds: [String]?

        public init(roleSlugs: [String]? = nil, organizationIds: [String]? = nil) {
            self.roleSlugs = roleSlugs
            self.organizationIds = organizationIds
        }
    }
}

extension WorkOSContracts1.Agents.Blueprints.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvocableAs: Hashable, Sendable, JSON.Coded {
        public var instanceTypes: [WorkOSContracts1.Agents.Blueprints.Request.Create.InvocableAs.InstanceTypes]?

        public init(instanceTypes: [WorkOSContracts1.Agents.Blueprints.Request.Create.InvocableAs.InstanceTypes]? = nil) {
            self.instanceTypes = instanceTypes
        }
    }
}

extension WorkOSContracts1.Agents.Blueprints.Request.Create {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionSettings: Hashable, Sendable, JSON.Coded {
        public var maxAgeSeconds: Int64
        public var accessTokenTtlSeconds: Int64
        public var refreshTokenTtlSeconds: Int64

        public init(maxAgeSeconds: Int64, accessTokenTtlSeconds: Int64, refreshTokenTtlSeconds: Int64) {
            self.maxAgeSeconds = maxAgeSeconds
            self.accessTokenTtlSeconds = accessTokenTtlSeconds
            self.refreshTokenTtlSeconds = refreshTokenTtlSeconds
        }
    }
}

extension WorkOSContracts1.Agents.Blueprints.Request.Update.PermissionsEnforcement {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "rbac": .rbac
            case "static": .`static`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rbac: "rbac"
        case .`static`: "static"
        case .other(let value): value
        }
    }
}

extension WorkOSContracts1.Agents.Blueprints.Request.Update.AllowedAuthMethods {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api_key": .apiKey
            case "mcp": .mcp
            case "ema": .ema
            case "agent_registration": .agentRegistration
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .apiKey: "api_key"
        case .mcp: "mcp"
        case .ema: "ema"
        case .agentRegistration: "agent_registration"
        case .other(let value): value
        }
    }
}

extension WorkOSContracts1.Agents.Blueprints.Request.Update.Permissions.Object.InstanceTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "delegated": .delegated
            case "autonomous": .autonomous
            case "anonymous": .anonymous
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .delegated: "delegated"
        case .autonomous: "autonomous"
        case .anonymous: "anonymous"
        case .other(let value): value
        }
    }
}

extension WorkOSContracts1.Agents.Blueprints.Request.Update.Permissions.Object {
    public enum InstanceTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case delegated
        case autonomous
        case anonymous
        case other(String)
    }
}

extension WorkOSContracts1.Agents.Blueprints.Request.Update.Permissions {
    public static var coder: WorkOS.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && WorkOS.has(json, ["slug", "instance_types"]) { return .object(try WorkOSContracts1.Agents.Blueprints.Request.Update.Permissions.Object.coder.parse(json: json)) }
                if json.isString { return .text(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .object(let value): try WorkOSContracts1.Agents.Blueprints.Request.Update.Permissions.Object.coder.json(value)
                case .text(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension WorkOSContracts1.Agents.Blueprints.Request.Update.Permissions {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Object: Hashable, Sendable, JSON.Coded {
        public var slug: String
        public var instanceTypes: [WorkOSContracts1.Agents.Blueprints.Request.Update.Permissions.Object.InstanceTypes]

        public init(slug: String, instanceTypes: [WorkOSContracts1.Agents.Blueprints.Request.Update.Permissions.Object.InstanceTypes]) {
            self.slug = slug
            self.instanceTypes = instanceTypes
        }
    }
}

extension WorkOSContracts1.Agents.Blueprints.Request.Update.Connectors.ConnectionOwner {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .organization: "organization"
        case .other(let value): value
        }
    }
}

extension WorkOSContracts1.Agents.Blueprints.Request.Update.Connectors {
    public enum ConnectionOwner: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case organization
        case other(String)
    }
}

extension WorkOSContracts1.Agents.Blueprints.Request.Update.InvocableAs.InstanceTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "delegated": .delegated
            case "autonomous": .autonomous
            case "anonymous": .anonymous
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .delegated: "delegated"
        case .autonomous: "autonomous"
        case .anonymous: "anonymous"
        case .other(let value): value
        }
    }
}

extension WorkOSContracts1.Agents.Blueprints.Request.Update.InvocableAs {
    public enum InstanceTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case delegated
        case autonomous
        case anonymous
        case other(String)
    }
}

extension WorkOSContracts1.Agents.Blueprints.Request.Update {
    public enum PermissionsEnforcement: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rbac
        case `static`
        case other(String)
    }
}

extension WorkOSContracts1.Agents.Blueprints.Request.Update {
    public enum AllowedAuthMethods: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case apiKey
        case mcp
        case ema
        case agentRegistration
        case other(String)
    }
}

extension WorkOSContracts1.Agents.Blueprints.Request.Update {
    public enum Permissions: Hashable, Sendable, JSON.Coded {
        indirect case object(WorkOSContracts1.Agents.Blueprints.Request.Update.Permissions.Object)
        indirect case text(String)
        case other(JSON)
    }
}

extension WorkOSContracts1.Agents.Blueprints.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Connectors: Hashable, Sendable, JSON.Coded {
        public var slug: String
        public var connectionOwner: WorkOSContracts1.Agents.Blueprints.Request.Update.Connectors.ConnectionOwner

        public init(slug: String, connectionOwner: WorkOSContracts1.Agents.Blueprints.Request.Update.Connectors.ConnectionOwner) {
            self.slug = slug
            self.connectionOwner = connectionOwner
        }
    }
}

extension WorkOSContracts1.Agents.Blueprints.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvocableBy: Hashable, Sendable, JSON.Coded {
        public var roleSlugs: [String]?
        public var organizationIds: [String]?

        public init(roleSlugs: [String]? = nil, organizationIds: [String]? = nil) {
            self.roleSlugs = roleSlugs
            self.organizationIds = organizationIds
        }
    }
}

extension WorkOSContracts1.Agents.Blueprints.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvocableAs: Hashable, Sendable, JSON.Coded {
        public var instanceTypes: [WorkOSContracts1.Agents.Blueprints.Request.Update.InvocableAs.InstanceTypes]?

        public init(instanceTypes: [WorkOSContracts1.Agents.Blueprints.Request.Update.InvocableAs.InstanceTypes]? = nil) {
            self.instanceTypes = instanceTypes
        }
    }
}

extension WorkOSContracts1.Agents.Blueprints.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionSettings: Hashable, Sendable, JSON.Coded {
        public var maxAgeSeconds: Int64?
        public var accessTokenTtlSeconds: Int64?
        public var refreshTokenTtlSeconds: Int64?

        public init(maxAgeSeconds: Int64? = nil, accessTokenTtlSeconds: Int64? = nil, refreshTokenTtlSeconds: Int64? = nil) {
            self.maxAgeSeconds = maxAgeSeconds
            self.accessTokenTtlSeconds = accessTokenTtlSeconds
            self.refreshTokenTtlSeconds = refreshTokenTtlSeconds
        }
    }
}
