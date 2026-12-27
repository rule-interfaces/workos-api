public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts4.Widgets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Token: Token.Interface, Sendable {
        public protocol Interface {
            func create(_ request: WorkOSContracts4.Widgets.Token.Request.Create) async throws(WorkOS.Failure) -> WorkOS.WidgetSessionTokenResponse
        }
    }
}

extension WorkOSContracts4.Widgets.Token: HTTP.Interface {}

extension WorkOSContracts4.Widgets.Token.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "widgets/token"
        HTTP.Body.json(WorkOSContracts4.Widgets.Token.Request.Create.self)
    }
}

extension WorkOSContracts4.Widgets.Token {
    public enum Request {}
}

extension WorkOSContracts4.Widgets.Token.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var organizationId: String?
        public var userId: String?
        public var scopes: [WorkOSContracts4.Widgets.Token.Request.Create.Scopes]?

        public init(organizationId: String? = nil, userId: String? = nil, scopes: [WorkOSContracts4.Widgets.Token.Request.Create.Scopes]? = nil) {
            self.organizationId = organizationId
            self.userId = userId
            self.scopes = scopes
        }
    }
}

extension WorkOSContracts4.Widgets.Token.Request.Create.Scopes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "widgets:users-table:manage": .widgetsUsersTableManage
            case "widgets:user-api-keys:manage-self": .widgetsUserApiKeysManageSelf
            case "widgets:user-api-keys:manage-all": .widgetsUserApiKeysManageAll
            case "widgets:domain-verification:manage": .widgetsDomainVerificationManage
            case "widgets:sso:manage": .widgetsSsoManage
            case "widgets:api-keys:manage": .widgetsApiKeysManage
            case "widgets:dsync:manage": .widgetsDsyncManage
            case "widgets:audit-log-streaming:manage": .widgetsAuditLogStreamingManage
            case "widgets:pipes:manage": .widgetsPipesManage
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .widgetsUsersTableManage: "widgets:users-table:manage"
        case .widgetsUserApiKeysManageSelf: "widgets:user-api-keys:manage-self"
        case .widgetsUserApiKeysManageAll: "widgets:user-api-keys:manage-all"
        case .widgetsDomainVerificationManage: "widgets:domain-verification:manage"
        case .widgetsSsoManage: "widgets:sso:manage"
        case .widgetsApiKeysManage: "widgets:api-keys:manage"
        case .widgetsDsyncManage: "widgets:dsync:manage"
        case .widgetsAuditLogStreamingManage: "widgets:audit-log-streaming:manage"
        case .widgetsPipesManage: "widgets:pipes:manage"
        case .other(let value): value
        }
    }
}

extension WorkOSContracts4.Widgets.Token.Request.Create {
    public enum Scopes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case widgetsUsersTableManage
        case widgetsUserApiKeysManageSelf
        case widgetsUserApiKeysManageAll
        case widgetsDomainVerificationManage
        case widgetsSsoManage
        case widgetsApiKeysManage
        case widgetsDsyncManage
        case widgetsAuditLogStreamingManage
        case widgetsPipesManage
        case other(String)
    }
}
