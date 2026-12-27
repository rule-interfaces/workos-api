public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Directories: Directories.Interface, Sendable {
        public protocol Interface {
            var groups: WorkOSContracts2.Directories.Groups { get }
            var users: WorkOSContracts2.Directories.Users { get }
            func list(_ query: WorkOSContracts2.Directories.Request.ListQuery) async throws(WorkOS.Failure) -> WorkOS.DirectoryList
            func get(id: String) async throws(WorkOS.Failure) -> WorkOS.Directory
            func delete(id: String) async throws(WorkOS.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, WorkOSContracts2.Directories.Reply.DeleteReply>
            func sync(id: String) async throws(WorkOS.Failure) -> WorkOS.DirectorySyncResponse
        }
    }
}

extension WorkOSContracts2.Directories: HTTP.Interface {}

extension WorkOSContracts2.Directories.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "directories"
        HTTP.Query.form(WorkOSContracts2.Directories.Request.ListQuery.self)
    }
}

extension WorkOSContracts2.Directories.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "directories"
        \.id
    }
}

extension WorkOSContracts2.Directories.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "directories"
        \.id
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<WorkOSContracts2.Directories.Reply.DeleteReply>>, WorkOS.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), WorkOSContracts2.Directories.Reply.DeleteReply.coder), or: WorkOS.Failure.refusal)
    }
}

extension WorkOSContracts2.Directories.Sync: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "directories"
        \.id
        "sync"
    }
}

extension WorkOSContracts2.Directories {
    public enum Request {}
}

extension WorkOSContracts2.Directories.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var before: String?
        public var after: String?
        public var limit: Int64?
        public var order: WorkOSContracts2.Directories.Request.ListQuery.Order?
        public var organizationId: String?
        public var search: String?
        public var domain: String?

        public init(
            before: String? = nil,
            after: String? = nil,
            limit: Int64? = nil,
            order: WorkOSContracts2.Directories.Request.ListQuery.Order? = nil,
            organizationId: String? = nil,
            search: String? = nil,
            domain: String? = nil
        ) {
            self.before = before
            self.after = after
            self.limit = limit
            self.order = order
            self.organizationId = organizationId
            self.search = search
            self.domain = domain
        }
    }
}

extension WorkOSContracts2.Directories {
    public enum Reply {}
}

extension WorkOSContracts2.Directories.Reply {
    public enum DeleteReply: Hashable, Sendable {
        case ok
        case accepted(JSON)
    }
}

extension WorkOSContracts2.Directories.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension WorkOSContracts2.Directories.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case normal
        case desc
        case asc
    }
}

extension WorkOSContracts2.Directories.Reply.DeleteReply {
    static var coder: HTTP.Reply.Cases<WorkOSContracts2.Directories.Reply.DeleteReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok
                case 202: .accepted(try HTTP.Reply.JSON(JSON.coder).parse(&reply))
                default: throw .malformed
                }
            },
            writing: { (value: WorkOSContracts2.Directories.Reply.DeleteReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok, 200): break
                case (.accepted(let value), 202): try HTTP.Reply.JSON(JSON.coder).serialize(value, into: &reply)
                default: throw .unprintable
                }
            }
        )
    }
}
