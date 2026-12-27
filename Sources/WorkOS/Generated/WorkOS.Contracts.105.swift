public import WorkOS_Types

extension WorkOS.Path.Sso {
    public struct Jwks: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.Sso {
    public var jwks: WorkOS.Path.Sso.Jwks { .init(contract: contract) }
}
