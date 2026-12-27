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

extension WorkOSContracts1.Agents.Claims {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Attempts: Attempts.Interface, Sendable {
        public protocol Interface {
            func update(_ request: WorkOSContracts1.Agents.Claims.Attempts.Request.Update) async throws(WorkOS.Failure) -> WorkOS.ClaimViewResponse
        }
    }
}

extension WorkOSContracts1.Agents.Claims.Attempts: HTTP.Interface {}

extension WorkOSContracts1.Agents.Claims.Attempts.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "agents/claims/attempts"
        HTTP.Body.json(WorkOSContracts1.Agents.Claims.Attempts.Request.Update.self)
    }
}

extension WorkOSContracts1.Agents.Claims.Attempts {
    public enum Request {}
}

extension WorkOSContracts1.Agents.Claims.Attempts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public let type: WorkOSContracts1.Agents.Claims.Attempts.Request.Update.TypeValue
        public var claimAttemptToken: String
        public var user: WorkOSContracts1.Agents.Claims.Attempts.Request.Update.User
        public var organizationId: String?

        public init(claimAttemptToken: String, user: WorkOSContracts1.Agents.Claims.Attempts.Request.Update.User, organizationId: String? = nil) {
            self.claimAttemptToken = claimAttemptToken
            self.user = user
            self.organizationId = organizationId
            self.type = .linkExternalUser
        }

        private init(
            type: WorkOSContracts1.Agents.Claims.Attempts.Request.Update.TypeValue,
            claimAttemptToken: String,
            user: WorkOSContracts1.Agents.Claims.Attempts.Request.Update.User,
            organizationId: String?
        ) {
            self.type = type
            self.claimAttemptToken = claimAttemptToken
            self.user = user
            self.organizationId = organizationId
        }
    }
}

extension WorkOSContracts1.Agents.Claims.Attempts.Request.Update.TypeValue {
    public var description: String { rawValue }
}

extension WorkOSContracts1.Agents.Claims.Attempts.Request.Update {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case linkExternalUser = "link_external_user"
    }
}

extension WorkOSContracts1.Agents.Claims.Attempts.Request.Update {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var externalId: String

        public init(email: Coder::Coder.Text<Email::Email.Address>, externalId: String) {
            self.email = email
            self.externalId = externalId
        }
    }
}
