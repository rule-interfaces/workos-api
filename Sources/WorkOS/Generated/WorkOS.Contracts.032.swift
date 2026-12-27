public import WorkOS_Types

extension WorkOS.Path {
    public struct Authkit: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path {
    public var authkit: WorkOS.Path.Authkit { .init(contract: contract) }
}
