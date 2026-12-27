import WorkOS_Contracts_1
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.ApiKeys {
    public struct Validations: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.ApiKeys {
    public var validations: WorkOS.Path.ApiKeys.Validations { .init(contract: contract) }
}

extension WorkOS.Path.ApiKeys.Validations {
    public func create(value: String) async throws(WorkOS.Failure) -> WorkOS.ApiKeyValidationResponse {
        try await self.contract.apiKeys.validations.create(WorkOSContracts1.ApiKeys.Validations.Request.Create(value: value))
    }
}
