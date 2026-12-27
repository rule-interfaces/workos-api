import WorkOS_Contracts_3
public import WorkOS_Types

extension WorkOS.Path.UserManagement.Sessions {
    public struct Revoke: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.UserManagement.Sessions {
    public var revoke: WorkOS.Path.UserManagement.Sessions.Revoke { .init(contract: contract) }
}

extension WorkOS.Path.UserManagement.Sessions.Revoke {
    public func create(sessionId: String) async throws(WorkOS.Failure) {
        try await self.contract.userManagement.sessions.revoke.create(WorkOSContracts3.UserManagement.Sessions.Revoke.Request.Create(sessionId: sessionId))
    }
}
