public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts2.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct ExternalId: ExternalId.Interface, Sendable {
        public protocol Interface {
            func get(externalId: String) async throws(WorkOS.Failure) -> WorkOS.Organization
        }
    }
}

extension WorkOSContracts2.Organizations.ExternalId: HTTP.Interface {}

extension WorkOSContracts2.Organizations.ExternalId.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "organizations/external_id"
        \.externalId
    }
}
