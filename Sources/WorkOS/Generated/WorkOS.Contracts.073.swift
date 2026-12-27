public import WorkOS_Types

extension WorkOS.Path.Connect {
    public struct ClientSecrets: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.Connect {
    public var clientSecrets: WorkOS.Path.Connect.ClientSecrets { .init(contract: contract) }
}
