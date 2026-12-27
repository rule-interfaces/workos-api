public import Coder
public import Email
import Email_JSON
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
    public struct ItContacts: ItContacts.Interface, Sendable {
        public protocol Interface {
            func list(id: String) async throws(WorkOS.Failure) -> WorkOS.ItContactList
            func create(id: String, _ request: WorkOSContracts2.Organizations.ItContacts.Request.Create) async throws(WorkOS.Failure) -> WorkOS.ItContact
            func delete(id: String, contactId: String) async throws(WorkOS.Failure)
            func invite(id: String, contactId: String, _ request: WorkOSContracts2.Organizations.ItContacts.Request.Invite) async throws(WorkOS.Failure)
            func revoke(id: String, contactId: String) async throws(WorkOS.Failure)
        }
    }
}

extension WorkOSContracts2.Organizations.ItContacts: HTTP.Interface {}

extension WorkOSContracts2.Organizations.ItContacts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("organizations/external_id/{}")
        "organizations"
        \.id
        "it_contacts"
    }
}

extension WorkOSContracts2.Organizations.ItContacts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "organizations"
        \.id
        "it_contacts"
        HTTP.Body.json(WorkOSContracts2.Organizations.ItContacts.Request.Create.self)
    }
}

extension WorkOSContracts2.Organizations.ItContacts.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "organizations"
        \.id
        "it_contacts"
        \.contactId
    }
}

extension WorkOSContracts2.Organizations.ItContacts.Invite: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "organizations"
        \.id
        "it_contacts"
        \.contactId
        "invite"
        HTTP.Body.json(WorkOSContracts2.Organizations.ItContacts.Request.Invite.self)
    }
}

extension WorkOSContracts2.Organizations.ItContacts.Revoke: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "organizations"
        \.id
        "it_contacts"
        \.contactId
        "revoke"
    }
}

extension WorkOSContracts2.Organizations.ItContacts {
    public enum Request {}
}

extension WorkOSContracts2.Organizations.ItContacts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>

        public init(email: Coder::Coder.Text<Email::Email.Address>) {
            self.email = email
        }
    }
}

extension WorkOSContracts2.Organizations.ItContacts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Invite: Hashable, Sendable, JSON.Coded {
        public var intents: [WorkOSContracts2.Organizations.ItContacts.Request.Invite.Intents]

        public init(intents: [WorkOSContracts2.Organizations.ItContacts.Request.Invite.Intents]) {
            self.intents = intents
        }
    }
}

extension WorkOSContracts2.Organizations.ItContacts.Request.Invite.Intents {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sso": .sso
            case "directory_sync": .directorySync
            case "log_streams": .logStreams
            case "domain_verification": .domainVerification
            case "bring_your_own_key": .bringYourOwnKey
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sso: "sso"
        case .directorySync: "directory_sync"
        case .logStreams: "log_streams"
        case .domainVerification: "domain_verification"
        case .bringYourOwnKey: "bring_your_own_key"
        case .other(let value): value
        }
    }
}

extension WorkOSContracts2.Organizations.ItContacts.Request.Invite {
    public enum Intents: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sso
        case directorySync
        case logStreams
        case domainVerification
        case bringYourOwnKey
        case other(String)
    }
}
