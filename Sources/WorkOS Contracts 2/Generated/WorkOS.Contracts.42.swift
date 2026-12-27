public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts2.Radar {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Lists: Lists.Interface, Sendable {
        public protocol Interface {
            func update(
                type: String,
                action: String,
                _ request: WorkOSContracts2.Radar.Lists.Request.Update
            ) async throws(WorkOS.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, WorkOSContracts2.Radar.Lists.Reply.UpdateReply>
            func delete(type: String, action: String, _ request: WorkOSContracts2.Radar.Lists.Request.Delete) async throws(WorkOS.Failure)
        }
    }
}

extension WorkOSContracts2.Radar.Lists: HTTP.Interface {}

extension WorkOSContracts2.Radar.Lists.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "radar/lists"
        \.type
        \.action
        HTTP.Body.json(WorkOSContracts2.Radar.Lists.Request.Update.self)
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Cases<WorkOSContracts2.Radar.Lists.Reply.UpdateReply>>, WorkOS.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), WorkOSContracts2.Radar.Lists.Reply.UpdateReply.coder), or: WorkOS.Failure.refusal)
    }
}

extension WorkOSContracts2.Radar.Lists.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "radar/lists"
        \.type
        \.action
        HTTP.Body.json(WorkOSContracts2.Radar.Lists.Request.Delete.self)
    }
}

extension WorkOSContracts2.Radar.Lists {
    public enum Request {}
}

extension WorkOSContracts2.Radar.Lists.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var entry: String

        public init(entry: String) {
            self.entry = entry
        }
    }
}

extension WorkOSContracts2.Radar.Lists.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Delete: Hashable, Sendable, JSON.Coded {
        public var entry: String

        public init(entry: String) {
            self.entry = entry
        }
    }
}

extension WorkOSContracts2.Radar.Lists {
    public enum Reply {}
}

extension WorkOSContracts2.Radar.Lists.Reply {
    public enum UpdateReply: Hashable, Sendable {
        case ok(WorkOS.RadarListEntryAlreadyPresentResponse)
        case created
        case noContent
    }
}

extension WorkOSContracts2.Radar.Lists.Reply.UpdateReply {
    static var coder: HTTP.Reply.Cases<WorkOSContracts2.Radar.Lists.Reply.UpdateReply> {
        .init(
            reading: { (status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch status.code {
                case 200: .ok(try HTTP.Reply.JSON(WorkOS.RadarListEntryAlreadyPresentResponse.coder).parse(&reply))
                case 201: .created
                case 204: .noContent
                default: throw .malformed
                }
            },
            writing: { (value: WorkOSContracts2.Radar.Lists.Reply.UpdateReply, status: HTTP.Status, reply: inout HTTP.Router.Response) throws(HTTP.Router.Error) in
                switch (value, status.code) {
                case (.ok(let value), 200): try HTTP.Reply.JSON(WorkOS.RadarListEntryAlreadyPresentResponse.coder).serialize(value, into: &reply)
                case (.created, 201): break
                case (.noContent, 204): break
                default: throw .unprintable
                }
            }
        )
    }
}
