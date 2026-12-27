public import WorkOS_Types

extension WorkOS.Path {
    public struct Auth: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path {
    public var auth: WorkOS.Path.Auth { .init(contract: contract) }
}
