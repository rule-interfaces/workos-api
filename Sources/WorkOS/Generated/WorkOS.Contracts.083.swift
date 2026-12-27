public import Coder
public import Form
import Form_IETF_RFC_3339
public import IETF_RFC_3339
import WorkOS_Contracts_2
public import WorkOS_Types

extension WorkOS.Path {
    public struct Events: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path {
    public var events: WorkOS.Path.Events { .init(contract: contract) }
}

extension WorkOS.Path.Events {
    public func list(
        events: WorkOS.Joined<String>,
        after: String? = nil,
        limit: Int64? = nil,
        rangeStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        rangeEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        organizationId: String? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.EventList {
        try await self.contract.events.list(
            WorkOSContracts2.Events.Request.ListQuery(events: events, after: after, limit: limit, rangeStart: rangeStart, rangeEnd: rangeEnd, organizationId: organizationId)
        )
    }
}
