public import Coder
public import Email
import Email_JSON
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts2.Platform {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Teams: Teams.Interface, Sendable {
        public protocol Interface {
            func create(_ request: WorkOSContracts2.Platform.Teams.Request.Create) async throws(WorkOS.Failure) -> WorkOS.Team
            func get(teamId: String) async throws(WorkOS.Failure) -> WorkOS.Team
        }
    }
}

extension WorkOSContracts2.Platform.Teams: HTTP.Interface {}

extension WorkOSContracts2.Platform.Teams.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "platform/teams"
        HTTP.Body.json(WorkOSContracts2.Platform.Teams.Request.Create.self)
    }
}

extension WorkOSContracts2.Platform.Teams.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "platform/teams"
        \.teamId
    }
}

extension WorkOSContracts2.Platform.Teams {
    public enum Request {}
}

extension WorkOSContracts2.Platform.Teams.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var adminEmail: Coder::Coder.Text<Email::Email.Address>
        public var name: String

        public init(adminEmail: Coder::Coder.Text<Email::Email.Address>, name: String) {
            self.adminEmail = adminEmail
            self.name = name
        }
    }
}
