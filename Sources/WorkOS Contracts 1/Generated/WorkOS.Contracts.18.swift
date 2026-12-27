public import HTTP
public import HTTP_Router_Interface
public import Interface

extension WorkOSContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AuditLogs: AuditLogs.Interface, Sendable {
        public protocol Interface {
            var actions: WorkOSContracts1.AuditLogs.Actions { get }
            var events: WorkOSContracts1.AuditLogs.Events { get }
            var exports: WorkOSContracts1.AuditLogs.Exports { get }
        }
    }
}

extension WorkOSContracts1.AuditLogs: HTTP.Interface {}
