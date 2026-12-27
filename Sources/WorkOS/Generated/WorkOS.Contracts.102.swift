public import HTTP
public import HTTP_Router_Reply
public import WorkOS_Contracts_2
public import WorkOS_Types

extension WorkOS.Path.Radar {
    public struct List: Sendable {
        package let contract: WorkOSContracts.API
        package let type: String
        package let action: String
    }
}

extension WorkOS.Path.Radar {
    public func list(_ type: String, _ action: String) -> WorkOS.Path.Radar.List { .init(contract: contract, type: type, action: action) }
}

extension WorkOS.Path.Radar.List {
    public func update(entry: String) async throws(WorkOS.Failure) -> WorkOSContracts2.Radar.Lists.Reply.UpdateReply {
        try await self.contract.radar.lists.update(type: self.type, action: self.action, WorkOSContracts2.Radar.Lists.Request.Update(entry: entry)).body
    }

    public func delete(entry: String) async throws(WorkOS.Failure) {
        try await self.contract.radar.lists.delete(type: self.type, action: self.action, WorkOSContracts2.Radar.Lists.Request.Delete(entry: entry))
    }

    public func updateReply(entry: String) async throws(WorkOS.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, WorkOSContracts2.Radar.Lists.Reply.UpdateReply> {
        try await self.contract.radar.lists.update(type: self.type, action: self.action, WorkOSContracts2.Radar.Lists.Request.Update(entry: entry))
    }
}
