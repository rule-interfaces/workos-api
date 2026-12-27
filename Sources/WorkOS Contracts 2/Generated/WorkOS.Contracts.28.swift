public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts2.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct IssuerTrusts: IssuerTrusts.Interface, Sendable {
        public protocol Interface {
            func list(id: String) async throws(WorkOS.Failure) -> WorkOS.IssuerTrustList
            func create(id: String, _ request: WorkOSContracts2.Organizations.IssuerTrusts.Request.Create) async throws(WorkOS.Failure) -> WorkOS.IssuerTrust
            func get(id: String, issuerTrustId: String) async throws(WorkOS.Failure) -> WorkOS.IssuerTrust
            func update(id: String, issuerTrustId: String, _ request: WorkOSContracts2.Organizations.IssuerTrusts.Request.Update) async throws(WorkOS.Failure) -> WorkOS.IssuerTrust
            func delete(id: String, issuerTrustId: String) async throws(WorkOS.Failure)
        }
    }
}

extension WorkOSContracts2.Organizations.IssuerTrusts: HTTP.Interface {}

extension WorkOSContracts2.Organizations.IssuerTrusts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("organizations/external_id/{}")
        "organizations"
        \.id
        "issuer_trusts"
    }
}

extension WorkOSContracts2.Organizations.IssuerTrusts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "organizations"
        \.id
        "issuer_trusts"
        HTTP.Body.json(WorkOSContracts2.Organizations.IssuerTrusts.Request.Create.self)
    }
}

extension WorkOSContracts2.Organizations.IssuerTrusts.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "organizations"
        \.id
        "issuer_trusts"
        \.issuerTrustId
    }
}

extension WorkOSContracts2.Organizations.IssuerTrusts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "organizations"
        \.id
        "issuer_trusts"
        \.issuerTrustId
        HTTP.Body.json(WorkOSContracts2.Organizations.IssuerTrusts.Request.Update.self)
    }
}

extension WorkOSContracts2.Organizations.IssuerTrusts.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "organizations"
        \.id
        "issuer_trusts"
        \.issuerTrustId
    }
}

extension WorkOSContracts2.Organizations.IssuerTrusts {
    public enum Request {}
}

extension WorkOSContracts2.Organizations.IssuerTrusts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var type: WorkOSContracts2.Organizations.IssuerTrusts.Request.Create.TypeValue
        public var issuer: String

        public init(type: WorkOSContracts2.Organizations.IssuerTrusts.Request.Create.TypeValue, issuer: String) {
            self.type = type
            self.issuer = issuer
        }
    }
}

extension WorkOSContracts2.Organizations.IssuerTrusts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?

        public init(enabled: Bool? = nil) {
            self.enabled = enabled
        }
    }
}

extension WorkOSContracts2.Organizations.IssuerTrusts.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "claude": .claude
            case "openai": .openai
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .claude: "claude"
        case .openai: "openai"
        case .other(let value): value
        }
    }
}

extension WorkOSContracts2.Organizations.IssuerTrusts.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case claude
        case openai
        case other(String)
    }
}
