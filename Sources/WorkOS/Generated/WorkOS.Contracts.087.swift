public import WorkOS_Types

extension WorkOS.Path.Organizations {
    public struct ExternalId: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.Organizations {
    public var externalId: WorkOS.Path.Organizations.ExternalId { .init(contract: contract) }
}
