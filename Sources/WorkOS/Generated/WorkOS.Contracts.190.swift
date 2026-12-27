public import WorkOS_Contracts_4
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Widgets {
    public struct Token: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.Widgets {
    public var token: WorkOS.Path.Widgets.Token { .init(contract: contract) }
}

extension WorkOS.Path.Widgets.Token {
    public func create(
        organizationId: String? = nil,
        userId: String? = nil,
        scopes: [WorkOSContracts4.Widgets.Token.Request.Create.Scopes]? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.WidgetSessionTokenResponse {
        try await self.contract.widgets.token.create(WorkOSContracts4.Widgets.Token.Request.Create(organizationId: organizationId, userId: userId, scopes: scopes))
    }
}
