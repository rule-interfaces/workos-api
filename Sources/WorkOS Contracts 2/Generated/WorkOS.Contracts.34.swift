public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import WorkOS_Types

extension WorkOSContracts2.Portal {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RevokeLink: RevokeLink.Interface, Sendable {
        public protocol Interface {
            func create(_ request: WorkOSContracts2.Portal.RevokeLink.Request.Create) async throws(WorkOS.Failure)
        }
    }
}

extension WorkOSContracts2.Portal.RevokeLink: HTTP.Interface {}

extension WorkOSContracts2.Portal.RevokeLink.Create: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "portal/revoke_link"
        HTTP.Body.json(WorkOSContracts2.Portal.RevokeLink.Request.Create.self)
    }
}

extension WorkOSContracts2.Portal.RevokeLink {
    public enum Request {}
}

extension WorkOSContracts2.Portal.RevokeLink.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var organization: String
        public var externalUserId: String

        public init(organization: String, externalUserId: String) {
            self.organization = organization
            self.externalUserId = externalUserId
        }
    }
}
