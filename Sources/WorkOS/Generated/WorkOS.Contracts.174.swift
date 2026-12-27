public import WorkOS_Types

extension WorkOS.Path {
    public struct Vault: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path {
    public var vault: WorkOS.Path.Vault { .init(contract: contract) }
}
