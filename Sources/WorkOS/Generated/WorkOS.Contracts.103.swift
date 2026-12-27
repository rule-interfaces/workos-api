public import WorkOS_Types

extension WorkOS.Path {
    public struct Sso: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path {
    public var sso: WorkOS.Path.Sso { .init(contract: contract) }
}
