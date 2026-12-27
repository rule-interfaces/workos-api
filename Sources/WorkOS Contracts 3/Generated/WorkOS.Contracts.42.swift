public import Coder
public import Email
import Email_Form
import Email_JSON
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

extension WorkOSContracts3.UserManagement.Waitlists {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Entries: Entries.Interface, Sendable {
        public protocol Interface {
            func list(
                id: String,
                _ query: WorkOSContracts3.UserManagement.Waitlists.Entries.Request.ListQuery
            ) async throws(WorkOS.Failure) -> WorkOSContracts3.UserManagement.Waitlists.Entries.Reply.List
            func create(id: String, _ request: WorkOSContracts3.UserManagement.Waitlists.Entries.Request.Create) async throws(WorkOS.Failure) -> WorkOS.WaitlistEntry
        }
    }
}

extension WorkOSContracts3.UserManagement.Waitlists.Entries: HTTP.Interface {}

extension WorkOSContracts3.UserManagement.Waitlists.Entries.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "user_management/waitlists"
        \.id
        "entries"
        HTTP.Query.form(WorkOSContracts3.UserManagement.Waitlists.Entries.Request.ListQuery.self)
    }
}

extension WorkOSContracts3.UserManagement.Waitlists.Entries.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "user_management/waitlists"
        \.id
        "entries"
        HTTP.Body.json(WorkOSContracts3.UserManagement.Waitlists.Entries.Request.Create.self)
    }
}

extension WorkOSContracts3.UserManagement.Waitlists.Entries {
    public enum Request {}
}

extension WorkOSContracts3.UserManagement.Waitlists.Entries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var before: String?
        public var after: String?
        public var limit: Int64?
        public var order: WorkOSContracts3.UserManagement.Waitlists.Entries.Request.ListQuery.Order?
        public var state: WorkOSContracts3.UserManagement.Waitlists.Entries.Request.ListQuery.State?
        public var email: String?

        public init(
            before: String? = nil,
            after: String? = nil,
            limit: Int64? = nil,
            order: WorkOSContracts3.UserManagement.Waitlists.Entries.Request.ListQuery.Order? = nil,
            state: WorkOSContracts3.UserManagement.Waitlists.Entries.Request.ListQuery.State? = nil,
            email: String? = nil
        ) {
            self.before = before
            self.after = after
            self.limit = limit
            self.order = order
            self.state = state
            self.email = email
        }
    }
}

extension WorkOSContracts3.UserManagement.Waitlists.Entries.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var additionalFields: [String: String]?
        public var sendConfirmationEmail: Bool?

        public init(email: Coder::Coder.Text<Email::Email.Address>, additionalFields: [String: String]? = nil, sendConfirmationEmail: Bool? = nil) {
            self.email = email
            self.additionalFields = additionalFields
            self.sendConfirmationEmail = sendConfirmationEmail
        }
    }
}

extension WorkOSContracts3.UserManagement.Waitlists.Entries {
    public enum Reply {}
}

extension WorkOSContracts3.UserManagement.Waitlists.Entries.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var object: String?
        public var listMetadata: WorkOSContracts3.UserManagement.Waitlists.Entries.Reply.List.ListMetadata?
        public var data: [WorkOS.WaitlistEntry]?

        public init(object: String? = nil, listMetadata: WorkOSContracts3.UserManagement.Waitlists.Entries.Reply.List.ListMetadata? = nil, data: [WorkOS.WaitlistEntry]? = nil) {
            self.object = object
            self.listMetadata = listMetadata
            self.data = data
        }
    }
}

extension WorkOSContracts3.UserManagement.Waitlists.Entries.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension WorkOSContracts3.UserManagement.Waitlists.Entries.Request.ListQuery.State {
    public var description: String { rawValue }
}

extension WorkOSContracts3.UserManagement.Waitlists.Entries.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case normal
        case desc
        case asc
    }
}

extension WorkOSContracts3.UserManagement.Waitlists.Entries.Request.ListQuery {
    public enum State: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case pending
        case approved
        case denied
    }
}

extension WorkOSContracts3.UserManagement.Waitlists.Entries.Reply.List {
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
