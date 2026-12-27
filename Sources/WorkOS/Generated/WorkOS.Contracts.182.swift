public import WorkOS_Types

extension WorkOS.Path.Vault.V1.Kv {
    public struct Name: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.Vault.V1.Kv {
    public var name: WorkOS.Path.Vault.V1.Kv.Name { .init(contract: contract) }
}
