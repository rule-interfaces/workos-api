import WorkOS_Contracts_2
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.DataIntegrations {
    public struct Finish: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.DataIntegrations {
    public var finish: WorkOS.Path.DataIntegrations.Finish { .init(contract: contract) }
}

extension WorkOS.Path.DataIntegrations.Finish {
    public func create(connectCode: String, codeVerifier: String, state: String? = nil) async throws(WorkOS.Failure) -> WorkOS.DataIntegrationFinishConnectionResponse {
        try await self.contract.dataIntegrations.finish.create(WorkOSContracts2.DataIntegrations.Finish.Request.Create(connectCode: connectCode, codeVerifier: codeVerifier, state: state))
    }
}
