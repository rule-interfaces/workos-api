public import HTTP
public import HTTP_Router_Reply
import WorkOS_Contracts_1
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path {
    public struct Connection: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path {
    public func connection(_ id: String) -> WorkOS.Path.Connection { .init(contract: contract, id: id) }
}

extension WorkOS.Path.Connection {
    public func get() async throws(WorkOS.Failure) -> WorkOS.Connection { try await self.contract.connections.get(id: self.id) }

    public func update(
        name: String? = nil,
        externalId: String? = nil,
        connectionType: String? = nil,
        attributeMaps: WorkOS.PatchConnectionAttributeMaps? = nil,
        samlOptions: WorkOS.PatchConnectionSamlOptions? = nil,
        oidcOptions: WorkOS.PatchConnectionOidcOptions? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.Connection {
        try await self.contract.connections.update(
            id: self.id,
            WorkOSContracts1.Connections.Request.Update(
                name: name,
                externalId: externalId,
                connectionType: connectionType,
                attributeMaps: attributeMaps,
                samlOptions: samlOptions,
                oidcOptions: oidcOptions
            )
        )
    }

    public func delete() async throws(WorkOS.Failure) { _ = try await self.contract.connections.delete(id: self.id) }

    public func deleteReply() async throws(WorkOS.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> { try await self.contract.connections.delete(id: self.id) }
}
