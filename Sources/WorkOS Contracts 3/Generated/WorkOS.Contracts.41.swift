public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import WorkOS_Types

extension WorkOSContracts3.UserManagement {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct WaitlistEntries: WaitlistEntries.Interface, Sendable {
        public protocol Interface {
            func delete(id: String) async throws(WorkOS.Failure)
            func approve(id: String) async throws(WorkOS.Failure) -> WorkOSContracts3.UserManagement.WaitlistEntries.Reply.Approve
            func deny(id: String) async throws(WorkOS.Failure) -> WorkOSContracts3.UserManagement.WaitlistEntries.Reply.Deny
        }
    }
}

extension WorkOSContracts3.UserManagement.WaitlistEntries: HTTP.Interface {}

extension WorkOSContracts3.UserManagement.WaitlistEntries.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "user_management/waitlist_entries"
        \.id
    }
}

extension WorkOSContracts3.UserManagement.WaitlistEntries.Approve: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "user_management/waitlist_entries"
        \.id
        "approve"
    }
}

extension WorkOSContracts3.UserManagement.WaitlistEntries.Deny: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "user_management/waitlist_entries"
        \.id
        "deny"
    }
}

extension WorkOSContracts3.UserManagement.WaitlistEntries {
    public enum Reply {}
}

extension WorkOSContracts3.UserManagement.WaitlistEntries.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Approve: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var email: String
        public var state: WorkOSContracts3.UserManagement.WaitlistEntries.Reply.Approve.State
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public let object: WorkOSContracts3.UserManagement.WaitlistEntries.Reply.Approve.Object
        public var approvedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var additionalFields: [String: String]?
        public var waitlistId: String?

        public init(
            id: String,
            email: String,
            state: WorkOSContracts3.UserManagement.WaitlistEntries.Reply.Approve.State,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            approvedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            additionalFields: [String: String]? = nil,
            waitlistId: String? = nil
        ) {
            self.id = id
            self.email = email
            self.state = state
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.approvedAt = approvedAt
            self.additionalFields = additionalFields
            self.waitlistId = waitlistId
            self.object = .waitlistEntry
        }

        private init(
            id: String,
            email: String,
            state: WorkOSContracts3.UserManagement.WaitlistEntries.Reply.Approve.State,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            object: WorkOSContracts3.UserManagement.WaitlistEntries.Reply.Approve.Object,
            approvedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            additionalFields: [String: String]?,
            waitlistId: String?
        ) {
            self.id = id
            self.email = email
            self.state = state
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.object = object
            self.approvedAt = approvedAt
            self.additionalFields = additionalFields
            self.waitlistId = waitlistId
        }
    }
}

extension WorkOSContracts3.UserManagement.WaitlistEntries.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Deny: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var email: String
        public var state: WorkOSContracts3.UserManagement.WaitlistEntries.Reply.Deny.State
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public let object: WorkOSContracts3.UserManagement.WaitlistEntries.Reply.Deny.Object
        public var approvedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var additionalFields: [String: String]?
        public var waitlistId: String?

        public init(
            id: String,
            email: String,
            state: WorkOSContracts3.UserManagement.WaitlistEntries.Reply.Deny.State,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            approvedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            additionalFields: [String: String]? = nil,
            waitlistId: String? = nil
        ) {
            self.id = id
            self.email = email
            self.state = state
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.approvedAt = approvedAt
            self.additionalFields = additionalFields
            self.waitlistId = waitlistId
            self.object = .waitlistEntry
        }

        private init(
            id: String,
            email: String,
            state: WorkOSContracts3.UserManagement.WaitlistEntries.Reply.Deny.State,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            object: WorkOSContracts3.UserManagement.WaitlistEntries.Reply.Deny.Object,
            approvedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            additionalFields: [String: String]?,
            waitlistId: String?
        ) {
            self.id = id
            self.email = email
            self.state = state
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.object = object
            self.approvedAt = approvedAt
            self.additionalFields = additionalFields
            self.waitlistId = waitlistId
        }
    }
}

extension WorkOSContracts3.UserManagement.WaitlistEntries.Reply.Approve.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "approved": .approved
            case "denied": .denied
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .approved: "approved"
        case .denied: "denied"
        case .other(let value): value
        }
    }
}

extension WorkOSContracts3.UserManagement.WaitlistEntries.Reply.Approve.Object {
    public var description: String { rawValue }
}

extension WorkOSContracts3.UserManagement.WaitlistEntries.Reply.Approve {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case approved
        case denied
        case other(String)
    }
}

extension WorkOSContracts3.UserManagement.WaitlistEntries.Reply.Approve {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case waitlistEntry = "waitlist_entry"
    }
}

extension WorkOSContracts3.UserManagement.WaitlistEntries.Reply.Deny.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "approved": .approved
            case "denied": .denied
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .approved: "approved"
        case .denied: "denied"
        case .other(let value): value
        }
    }
}

extension WorkOSContracts3.UserManagement.WaitlistEntries.Reply.Deny.Object {
    public var description: String { rawValue }
}

extension WorkOSContracts3.UserManagement.WaitlistEntries.Reply.Deny {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case approved
        case denied
        case other(String)
    }
}

extension WorkOSContracts3.UserManagement.WaitlistEntries.Reply.Deny {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case waitlistEntry = "waitlist_entry"
    }
}
