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

extension WorkOSContracts1.AuditLogs {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Exports: Exports.Interface, Sendable {
        public protocol Interface {
            func create(_ request: WorkOSContracts1.AuditLogs.Exports.Request.Create) async throws(WorkOS.Failure) -> WorkOS.AuditLogExport
            func get(auditLogExportId: String) async throws(WorkOS.Failure) -> WorkOS.AuditLogExport
        }
    }
}

extension WorkOSContracts1.AuditLogs.Exports: HTTP.Interface {}

extension WorkOSContracts1.AuditLogs.Exports.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "audit_logs/exports"
        HTTP.Body.json(WorkOSContracts1.AuditLogs.Exports.Request.Create.self)
    }
}

extension WorkOSContracts1.AuditLogs.Exports.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "audit_logs/exports"
        \.auditLogExportId
    }
}

extension WorkOSContracts1.AuditLogs.Exports {
    public enum Request {}
}

extension WorkOSContracts1.AuditLogs.Exports.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var organizationId: String
        public var rangeStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var rangeEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var actions: [String]?
        public var actors: [String]?
        public var actorNames: [String]?
        public var actorIds: [String]?
        public var targets: [String]?

        public init(
            organizationId: String,
            rangeStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            rangeEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            actions: [String]? = nil,
            actors: [String]? = nil,
            actorNames: [String]? = nil,
            actorIds: [String]? = nil,
            targets: [String]? = nil
        ) {
            self.organizationId = organizationId
            self.rangeStart = rangeStart
            self.rangeEnd = rangeEnd
            self.actions = actions
            self.actors = actors
            self.actorNames = actorNames
            self.actorIds = actorIds
            self.targets = targets
        }
    }
}
