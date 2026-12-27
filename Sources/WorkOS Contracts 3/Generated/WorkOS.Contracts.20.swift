public import Coder
public import Form
import Form_IETF_RFC_3986
public import Form_Macros
public import HTTP
public import HTTP_Router
public import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_Reply
public import IETF_RFC_3986
public import IETF_RFC_9110
public import Interface
public import WorkOS_Types

extension WorkOSContracts3.UserManagement.Sessions {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logout: Logout.Interface, Sendable {
        public protocol Interface {
            func get(
                _ query: WorkOSContracts3.UserManagement.Sessions.Logout.Request.GetQuery
            ) async throws(WorkOS.Failure) -> HTTP.Reply.Message<WorkOSContracts3.UserManagement.Sessions.Logout.Reply.GetHeaders, HTTP.Reply.Nothing>
        }
    }
}

extension WorkOSContracts3.UserManagement.Sessions.Logout: HTTP.Interface {}

extension WorkOSContracts3.UserManagement.Sessions.Logout.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "user_management/sessions/logout"
        HTTP.Query.form(WorkOSContracts3.UserManagement.Sessions.Logout.Request.GetQuery.self)
    }

    public static var reply:
        HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Header.Form<HTTP.Router.Response, WorkOSContracts3.UserManagement.Sessions.Logout.Reply.GetHeaders>, HTTP.Reply.Nothing>, WorkOS.Failure.Refusal>
    {
        .init(HTTP.Reply.Parts(HTTP.Header.reply(WorkOSContracts3.UserManagement.Sessions.Logout.Reply.GetHeaders.self), HTTP.Reply.Nothing()), or: WorkOS.Failure.refusal)
    }
}

extension WorkOSContracts3.UserManagement.Sessions.Logout {
    public enum Request {}
}

extension WorkOSContracts3.UserManagement.Sessions.Logout.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var sessionId: String
        public var returnTo: String?

        public init(sessionId: String, returnTo: String? = nil) {
            self.sessionId = sessionId
            self.returnTo = returnTo
        }
    }
}

extension WorkOSContracts3.UserManagement.Sessions.Logout {
    public enum Reply {}
}

extension WorkOSContracts3.UserManagement.Sessions.Logout.Reply {
    public struct GetHeaders: Hashable, Sendable, HTTP.Header.Record {
        public var location: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(location: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.location = location
        }
    }
}

extension WorkOSContracts3.UserManagement.Sessions.Logout.Reply.GetHeaders {
    public static var names: [String] { ["location"] }
    public static var lists: [String] { [] }
    public static var prefixes: [String] { [] }

    public init(values: Values, prefixed: [String: [String: String]]) {
        self.init(location: values.location)
    }

    public var values: Values { .init(location: location) }

    public var prefixed: [String: [String: String]] { [:] }
}

extension WorkOSContracts3.UserManagement.Sessions.Logout.Reply.GetHeaders {
    @Form(keys: .snake, arrays: .repeated)
    public struct Values: Hashable, Sendable, Form.Coded {
        public var location: Coder::Coder.Text<IETF.RFC.`3986`.URI>?

        public init(location: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil) {
            self.location = location
        }
    }
}
