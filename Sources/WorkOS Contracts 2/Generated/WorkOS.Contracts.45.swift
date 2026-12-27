public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts2.Sso {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Jwks: Jwks.Interface, Sendable {
        public protocol Interface {
            func get(clientId: String) async throws(WorkOS.Failure) -> WorkOS.JwksResponse
        }
    }
}

extension WorkOSContracts2.Sso.Jwks: HTTP.Interface {}

extension WorkOSContracts2.Sso.Jwks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "sso/jwks"
        \.clientId
    }
}
