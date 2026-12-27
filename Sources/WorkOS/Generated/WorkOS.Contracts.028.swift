public import WorkOS_Types

extension WorkOS.Path.Auth {
    public struct Factors: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.Auth {
    public var factors: WorkOS.Path.Auth.Factors { .init(contract: contract) }
}
