public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts1.Authkit.Oauth2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Complete: Complete.Interface, Sendable {
        public protocol Interface {
            func create(_ request: WorkOSContracts1.Authkit.Oauth2.Complete.Request.Create) async throws(WorkOS.Failure) -> WorkOS.ExternalAuthCompleteResponse
        }
    }
}

extension WorkOSContracts1.Authkit.Oauth2.Complete: HTTP.Interface {}

extension WorkOSContracts1.Authkit.Oauth2.Complete.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "authkit/oauth2/complete"
        HTTP.Body.json(WorkOSContracts1.Authkit.Oauth2.Complete.Request.Create.self)
    }
}

extension WorkOSContracts1.Authkit.Oauth2.Complete {
    public enum Request {}
}

extension WorkOSContracts1.Authkit.Oauth2.Complete.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var externalAuthId: String
        public var user: WorkOS.UserObject
        public var userConsentOptions: [WorkOS.UserConsentOption]?
        public var organizationId: String?

        public init(externalAuthId: String, user: WorkOS.UserObject, userConsentOptions: [WorkOS.UserConsentOption]? = nil, organizationId: String? = nil) {
            self.externalAuthId = externalAuthId
            self.user = user
            self.userConsentOptions = userConsentOptions
            self.organizationId = organizationId
        }
    }
}
