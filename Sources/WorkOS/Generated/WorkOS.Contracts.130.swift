public import HTTP
public import HTTP_Router_Reply
public import WorkOS_Contracts_3
public import WorkOS_Types

extension WorkOS.Path.UserManagement.Sessions {
    public struct Logout: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.UserManagement.Sessions {
    public var logout: WorkOS.Path.UserManagement.Sessions.Logout { .init(contract: contract) }
}

extension WorkOS.Path.UserManagement.Sessions.Logout {
    public func get(sessionId: String, returnTo: String? = nil) async throws(WorkOS.Failure) {
        _ = try await self.contract.userManagement.sessions.logout.get(WorkOSContracts3.UserManagement.Sessions.Logout.Request.GetQuery(sessionId: sessionId, returnTo: returnTo))
    }

    public func getReply(
        sessionId: String,
        returnTo: String? = nil
    ) async throws(WorkOS.Failure) -> HTTP.Reply.Message<WorkOSContracts3.UserManagement.Sessions.Logout.Reply.GetHeaders, HTTP.Reply.Nothing> {
        try await self.contract.userManagement.sessions.logout.get(WorkOSContracts3.UserManagement.Sessions.Logout.Request.GetQuery(sessionId: sessionId, returnTo: returnTo))
    }
}
