public import WorkOS_Types

extension WorkOS.Path.Authkit {
    public struct Oauth2: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.Authkit {
    public var oauth2: WorkOS.Path.Authkit.Oauth2 { .init(contract: contract) }
}
