public import WorkOS_Contracts_1
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Agents.Credentials {
    public struct Validate: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.Agents.Credentials {
    public var validate: WorkOS.Path.Agents.Credentials.Validate { .init(contract: contract) }
}

extension WorkOS.Path.Agents.Credentials.Validate {
    public func create(_ request: WorkOSContracts1.Agents.Credentials.Validate.Request.CreateBody) async throws(WorkOS.Failure) -> WorkOS.AgentCredentialValidation {
        try await self.contract.agents.credentials.validate.create(request)
    }
}
