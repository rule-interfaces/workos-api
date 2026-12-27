public import WorkOS_Types

extension WorkOS.Path.Auth {
    public struct Challenges: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.Auth {
    public var challenges: WorkOS.Path.Auth.Challenges { .init(contract: contract) }
}
