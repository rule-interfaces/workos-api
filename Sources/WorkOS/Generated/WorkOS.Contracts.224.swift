public import WorkOS_Types

extension WorkOS.Path.Organization {
    public struct ConnectedAccounts: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.Organization {
    public var connectedAccounts: WorkOS.Path.Organization.ConnectedAccounts { .init(contract: contract, id: id) }
}
