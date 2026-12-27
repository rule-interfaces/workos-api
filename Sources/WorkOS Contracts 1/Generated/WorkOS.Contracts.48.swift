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
public import WorkOS_Types_1

extension WorkOSContracts1.Connect.Applications {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ClientSecrets: ClientSecrets.Interface, Sendable {
        public protocol Interface {
            func list(id: String) async throws(WorkOS.Failure) -> [WorkOSContracts1.Connect.Applications.ClientSecrets.Reply.List]
            func create(id: String, _ request: JSON) async throws(WorkOS.Failure) -> WorkOS.NewConnectApplicationSecret
        }
    }
}

extension WorkOSContracts1.Connect.Applications.ClientSecrets: HTTP.Interface {}

extension WorkOSContracts1.Connect.Applications.ClientSecrets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "connect/applications"
        \.id
        "client_secrets"
    }
}

extension WorkOSContracts1.Connect.Applications.ClientSecrets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "connect/applications"
        \.id
        "client_secrets"
        HTTP.Body.json(JSON.self)
    }
}

extension WorkOSContracts1.Connect.Applications.ClientSecrets {
    public enum Reply {}
}

extension WorkOSContracts1.Connect.Applications.ClientSecrets.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public let object: WorkOSContracts1.Connect.Applications.ClientSecrets.Reply.List.Object
        public var id: String
        public var secretHint: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var lastUsedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            secretHint: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lastUsedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.secretHint = secretHint
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.lastUsedAt = lastUsedAt
            self.object = .connectApplicationSecret
        }

        private init(
            object: WorkOSContracts1.Connect.Applications.ClientSecrets.Reply.List.Object,
            id: String,
            secretHint: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            lastUsedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.object = object
            self.id = id
            self.secretHint = secretHint
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.lastUsedAt = lastUsedAt
        }
    }
}

extension WorkOSContracts1.Connect.Applications.ClientSecrets.Reply.List.Object {
    public var description: String { rawValue }
}

extension WorkOSContracts1.Connect.Applications.ClientSecrets.Reply.List {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connectApplicationSecret = "connect_application_secret"
    }
}
