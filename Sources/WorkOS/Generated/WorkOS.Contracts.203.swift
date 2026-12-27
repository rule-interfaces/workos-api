public import HTTP
public import HTTP_Router_Reply
public import WorkOS_Contracts_2
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path {
    public struct Directory: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path {
    public func directory(_ id: String) -> WorkOS.Path.Directory { .init(contract: contract, id: id) }
}

extension WorkOS.Path.Directory {
    public func get() async throws(WorkOS.Failure) -> WorkOS.Directory { try await self.contract.directories.get(id: self.id) }

    public func delete() async throws(WorkOS.Failure) -> WorkOSContracts2.Directories.Reply.DeleteReply { try await self.contract.directories.delete(id: self.id).body }

    public func sync() async throws(WorkOS.Failure) -> WorkOS.DirectorySyncResponse { try await self.contract.directories.sync(id: self.id) }

    public func deleteReply() async throws(WorkOS.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, WorkOSContracts2.Directories.Reply.DeleteReply> {
        try await self.contract.directories.delete(id: self.id)
    }
}
