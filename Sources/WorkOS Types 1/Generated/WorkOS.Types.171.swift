public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WaitlistUser: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var email: String
        public var state: WorkOS.WaitlistUser.State
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public let object: WorkOS.WaitlistUser.Object
        public var approvedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var additionalFields: [String: String]?
        public var waitlistId: String?

        public init(
            id: String,
            email: String,
            state: WorkOS.WaitlistUser.State,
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
            self.object = .waitlistUser
        }

        private init(
            id: String,
            email: String,
            state: WorkOS.WaitlistUser.State,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            object: WorkOS.WaitlistUser.Object,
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

extension WorkOS.WaitlistUser.State {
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

extension WorkOS.WaitlistUser.Object {
    public var description: String { rawValue }
}

extension WorkOS.WaitlistUser {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case approved
        case denied
        case other(String)
    }
}

extension WorkOS.WaitlistUser {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case waitlistUser = "waitlist_user"
    }
}
