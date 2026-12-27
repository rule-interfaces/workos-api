import WorkOS_Contracts_1
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Client {
    public struct Token: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.Client {
    public var token: WorkOS.Path.Client.Token { .init(contract: contract) }
}

extension WorkOS.Path.Client.Token {
    public func create(organizationId: String, userId: String) async throws(WorkOS.Failure) -> WorkOS.ClientApiTokenResponse {
        try await self.contract.client.token.create(WorkOSContracts1.Client.Token.Request.Create(organizationId: organizationId, userId: userId))
    }
}
