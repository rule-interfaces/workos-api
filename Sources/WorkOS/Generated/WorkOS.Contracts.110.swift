import WorkOS_Contracts_2
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Sso {
    public struct JwksStep: Sendable {
        package let contract: WorkOSContracts.API
        package let clientId: String
    }
}

extension WorkOS.Path.Sso {
    public func jwks(_ clientId: String) -> WorkOS.Path.Sso.JwksStep { .init(contract: contract, clientId: clientId) }
}

extension WorkOS.Path.Sso.JwksStep {
    public func get() async throws(WorkOS.Failure) -> WorkOS.JwksResponse { try await self.contract.sso.jwks.get(clientId: self.clientId) }
}
