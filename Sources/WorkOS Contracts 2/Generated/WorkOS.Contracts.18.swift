public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts2.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AuditLogConfiguration: AuditLogConfiguration.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(WorkOS.Failure) -> WorkOS.AuditLogConfiguration
        }
    }
}

extension WorkOSContracts2.Organizations.AuditLogConfiguration: HTTP.Interface {}

extension WorkOSContracts2.Organizations.AuditLogConfiguration.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("organizations/external_id/{}")
        "organizations"
        \.id
        "audit_log_configuration"
    }
}
