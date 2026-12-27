import WorkOS_Contracts_2
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Organizations {
    public struct ExternalIdStep: Sendable {
        package let contract: WorkOSContracts.API
        package let externalId: String
    }
}

extension WorkOS.Path.Organizations {
    public func externalId(_ externalId: String) -> WorkOS.Path.Organizations.ExternalIdStep { .init(contract: contract, externalId: externalId) }
}

extension WorkOS.Path.Organizations.ExternalIdStep {
    public func get() async throws(WorkOS.Failure) -> WorkOS.Organization { try await self.contract.organizations.externalId.get(externalId: self.externalId) }
}
