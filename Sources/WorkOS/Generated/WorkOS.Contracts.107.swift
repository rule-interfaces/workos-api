public import HTTP
public import HTTP_Router_Reply
public import WorkOS_Contracts_2
public import WorkOS_Types

extension WorkOS.Path.Sso.Logout {
    public struct Authorize: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.Sso.Logout {
    public var authorize: WorkOS.Path.Sso.Logout.Authorize { .init(contract: contract) }
}

extension WorkOS.Path.Sso.Logout.Authorize {
    public func create(profileId: String) async throws(WorkOS.Failure) -> WorkOSContracts2.Sso.Logout.Authorize.Reply.CreateReply {
        try await self.contract.sso.logout.authorize.create(WorkOSContracts2.Sso.Logout.Authorize.Request.Create(profileId: profileId)).body
    }

    public func createReply(profileId: String) async throws(WorkOS.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, WorkOSContracts2.Sso.Logout.Authorize.Reply.CreateReply> {
        try await self.contract.sso.logout.authorize.create(WorkOSContracts2.Sso.Logout.Authorize.Request.Create(profileId: profileId))
    }
}
