public import WorkOS_Types

extension WorkOS.Path.Vault {
    public struct V1: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.Vault {
    public var v1: WorkOS.Path.Vault.V1 { .init(contract: contract) }
}
