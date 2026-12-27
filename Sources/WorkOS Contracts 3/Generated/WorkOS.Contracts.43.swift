public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts3.UserManagement {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Waitlists: Waitlists.Interface, Sendable {
        public protocol Interface {
            var entries: WorkOSContracts3.UserManagement.Waitlists.Entries { get }
            func list() async throws(WorkOS.Failure) -> WorkOSContracts3.UserManagement.Waitlists.Reply.List
            func get(id: String) async throws(WorkOS.Failure) -> WorkOS.Waitlist
        }
    }
}

extension WorkOSContracts3.UserManagement.Waitlists: HTTP.Interface {}

extension WorkOSContracts3.UserManagement.Waitlists.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "user_management/waitlists"
    }
}

extension WorkOSContracts3.UserManagement.Waitlists.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "user_management/waitlists"
        \.id
    }
}

extension WorkOSContracts3.UserManagement.Waitlists {
    public enum Reply {}
}

extension WorkOSContracts3.UserManagement.Waitlists.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public let object: WorkOSContracts3.UserManagement.Waitlists.Reply.List.Object
        public var data: [WorkOS.Waitlist]
        public var listMetadata: WorkOSContracts3.UserManagement.Waitlists.Reply.List.ListMetadata

        public init(data: [WorkOS.Waitlist], listMetadata: WorkOSContracts3.UserManagement.Waitlists.Reply.List.ListMetadata) {
            self.data = data
            self.listMetadata = listMetadata
            self.object = .list
        }

        private init(object: WorkOSContracts3.UserManagement.Waitlists.Reply.List.Object, data: [WorkOS.Waitlist], listMetadata: WorkOSContracts3.UserManagement.Waitlists.Reply.List.ListMetadata) {
            self.object = object
            self.data = data
            self.listMetadata = listMetadata
        }
    }
}

extension WorkOSContracts3.UserManagement.Waitlists.Reply.List.Object {
    public var description: String { rawValue }
}

extension WorkOSContracts3.UserManagement.Waitlists.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension WorkOSContracts3.UserManagement.Waitlists.Reply.List {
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
