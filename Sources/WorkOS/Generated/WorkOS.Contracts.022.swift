public import Coder
public import IETF_RFC_3339
import WorkOS_Contracts_1
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.AuditLogs {
    public struct Exports: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.AuditLogs {
    public var exports: WorkOS.Path.AuditLogs.Exports { .init(contract: contract) }
}

extension WorkOS.Path.AuditLogs.Exports {
    public func create(
        organizationId: String,
        rangeStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        rangeEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
        actions: [String]? = nil,
        actors: [String]? = nil,
        actorNames: [String]? = nil,
        actorIds: [String]? = nil,
        targets: [String]? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.AuditLogExport {
        try await self.contract.auditLogs.exports.create(
            WorkOSContracts1.AuditLogs.Exports.Request.Create(
                organizationId: organizationId,
                rangeStart: rangeStart,
                rangeEnd: rangeEnd,
                actions: actions,
                actors: actors,
                actorNames: actorNames,
                actorIds: actorIds,
                targets: targets
            )
        )
    }
}
