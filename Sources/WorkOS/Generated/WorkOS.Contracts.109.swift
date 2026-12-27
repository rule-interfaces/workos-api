public import HTTP
public import HTTP_Router_Reply
public import WorkOS_Contracts_2
public import WorkOS_Types

extension WorkOS.Path.Sso {
    public struct Token: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.Sso {
    public var token: WorkOS.Path.Sso.Token { .init(contract: contract) }
}

extension WorkOS.Path.Sso.Token {
    public func create(
        _ query: WorkOSContracts2.Sso.Token.Request.CreateQuery,
        _ request: WorkOSContracts2.Sso.Token.Request.Create
    ) async throws(WorkOS.Failure) -> WorkOSContracts2.Sso.Token.Reply.CreateReply {
        try await self.contract.sso.token.create(query, request).body
    }

    public func createReply(
        _ query: WorkOSContracts2.Sso.Token.Request.CreateQuery,
        _ request: WorkOSContracts2.Sso.Token.Request.Create
    ) async throws(WorkOS.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, WorkOSContracts2.Sso.Token.Reply.CreateReply> {
        try await self.contract.sso.token.create(query, request)
    }
}
