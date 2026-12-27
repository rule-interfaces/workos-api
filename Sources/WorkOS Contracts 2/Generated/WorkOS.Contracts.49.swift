public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import WorkOS_Types

extension WorkOSContracts2.Sso {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Token: Token.Interface, Sendable {
        public protocol Interface {
            func create(
                _ query: WorkOSContracts2.Sso.Token.Request.CreateQuery,
                _ request: WorkOSContracts2.Sso.Token.Request.Create
            ) async throws(WorkOS.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, WorkOSContracts2.Sso.Token.Reply.CreateReply>
        }
    }
}

extension WorkOSContracts2.Sso.Token: HTTP.Interface {}

extension WorkOSContracts2.Sso.Token.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "sso/token"
        HTTP.Query.form(WorkOSContracts2.Sso.Token.Request.CreateQuery.self)
        HTTP.Body.json(WorkOSContracts2.Sso.Token.Request.Create.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<WorkOSContracts2.Sso.Token.Reply.CreateReply>>, WorkOS.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), WorkOSContracts2.Sso.Token.Reply.CreateReply.coder), or: WorkOS.Failure.refusal)
    }
}

extension WorkOSContracts2.Sso.Token {
    public enum Request {}
}

extension WorkOSContracts2.Sso.Token.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var clientId: String
        public var clientSecret: String
        public var grantType: WorkOSContracts2.Sso.Token.Request.CreateQuery.GrantType
        public var code: String?

        public init(clientId: String, clientSecret: String, grantType: WorkOSContracts2.Sso.Token.Request.CreateQuery.GrantType, code: String? = nil) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.grantType = grantType
            self.code = code
        }
    }
}

extension WorkOSContracts2.Sso.Token.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var clientSecret: String
        public var grantType: WorkOSContracts2.Sso.Token.Request.Create.GrantType
        public var code: String?
        public var codeVerifier: String?
        public var subjectToken: String?
        public var subjectTokenType: String?
        public var organizationId: String?

        public init(
            clientId: String,
            clientSecret: String,
            grantType: WorkOSContracts2.Sso.Token.Request.Create.GrantType,
            code: String? = nil,
            codeVerifier: String? = nil,
            subjectToken: String? = nil,
            subjectTokenType: String? = nil,
            organizationId: String? = nil
        ) {
            self.clientId = clientId
            self.clientSecret = clientSecret
            self.grantType = grantType
            self.code = code
            self.codeVerifier = codeVerifier
            self.subjectToken = subjectToken
            self.subjectTokenType = subjectTokenType
            self.organizationId = organizationId
        }
    }
}

extension WorkOSContracts2.Sso.Token {
    public enum Reply {}
}

extension WorkOSContracts2.Sso.Token.Reply {
    public enum CreateReply: Hashable, Sendable {
        case ok(WorkOS.SsoTokenResponse)
        case created
    }
}

extension WorkOSContracts2.Sso.Token.Request.CreateQuery.GrantType {
    public var description: String { rawValue }
}

extension WorkOSContracts2.Sso.Token.Request.CreateQuery {
    public enum GrantType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case authorizationCode = "authorization_code"
        case urnIetfParamsOauthGrantTypeTokenExchange = "urn:ietf:params:oauth:grant-type:token-exchange"
    }
}

extension WorkOSContracts2.Sso.Token.Request.Create.GrantType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "authorization_code": .authorizationCode
            case "urn:ietf:params:oauth:grant-type:token-exchange": .urnIetfParamsOauthGrantTypeTokenExchange
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authorizationCode: "authorization_code"
        case .urnIetfParamsOauthGrantTypeTokenExchange: "urn:ietf:params:oauth:grant-type:token-exchange"
        case .other(let value): value
        }
    }
}

extension WorkOSContracts2.Sso.Token.Request.Create {
    public enum GrantType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authorizationCode
        case urnIetfParamsOauthGrantTypeTokenExchange
        case other(String)
    }
}

extension WorkOSContracts2.Sso.Token.Reply.CreateReply {
    static var coder: HTTP.Reply.Cases<WorkOSContracts2.Sso.Token.Reply.CreateReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.JSON(WorkOS.SsoTokenResponse.coder).parse(&reply))
                case 201: .created
                default: throw .malformed
                }
            },
            writing: { (value: WorkOSContracts2.Sso.Token.Reply.CreateReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.JSON(WorkOS.SsoTokenResponse.coder).serialize(value, into: &reply)
                case (.created, 201): break
                default: throw .unprintable
                }
            }
        )
    }
}
