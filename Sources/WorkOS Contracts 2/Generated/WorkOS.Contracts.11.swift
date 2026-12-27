public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
import JSON
import JSON_IETF_RFC_3339
public import WorkOS_Types

extension WorkOSContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Events: Events.Interface, Sendable {
        public protocol Interface {
            func list(_ query: WorkOSContracts2.Events.Request.ListQuery) async throws(WorkOS.Failure) -> WorkOS.EventList
        }
    }
}

extension WorkOSContracts2.Events: HTTP.Interface {}

extension WorkOSContracts2.Events.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "events"
        HTTP.Query.form(WorkOSContracts2.Events.Request.ListQuery.self)
    }
}

extension WorkOSContracts2.Events {
    public enum Request {}
}

extension WorkOSContracts2.Events.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var events: WorkOS.Joined<String>
        public var after: String?
        public var limit: Int64?
        public var rangeStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var rangeEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var organizationId: String?

        public init(
            events: WorkOS.Joined<String>,
            after: String? = nil,
            limit: Int64? = nil,
            rangeStart: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            rangeEnd: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            organizationId: String? = nil
        ) {
            self.events = events
            self.after = after
            self.limit = limit
            self.rangeStart = rangeStart
            self.rangeEnd = rangeEnd
            self.organizationId = organizationId
        }
    }
}
