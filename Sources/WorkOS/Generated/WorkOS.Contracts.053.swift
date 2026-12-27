public import WorkOS_Types

extension WorkOS.Path.Authorization {
    public struct Organization: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.Authorization {
    public func organization(_ id: String) -> WorkOS.Path.Authorization.Organization { .init(contract: contract, id: id) }
}
