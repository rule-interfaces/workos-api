public import WorkOS_Types

extension WorkOS.Path.Authorization.Organization {
    public struct Resources: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.Authorization.Organization {
    public var resources: WorkOS.Path.Authorization.Organization.Resources { .init(contract: contract, id: id) }
}
