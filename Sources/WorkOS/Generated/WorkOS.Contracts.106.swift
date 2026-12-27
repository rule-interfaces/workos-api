import WorkOS_Contracts_2
public import WorkOS_Types

extension WorkOS.Path.Sso {
    public struct Logout: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.Sso {
    public var logout: WorkOS.Path.Sso.Logout { .init(contract: contract) }
}

extension WorkOS.Path.Sso.Logout {
    public func get(token: String) async throws(WorkOS.Failure) { try await self.contract.sso.logout.get(WorkOSContracts2.Sso.Logout.Request.GetQuery(token: token)) }
}
