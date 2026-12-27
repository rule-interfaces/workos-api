public import WorkOS_Types

extension WorkOS.Path.Authorization {
    public struct Group: Sendable {
        package let contract: WorkOSContracts.API
        package let groupId: String
    }
}

extension WorkOS.Path.Authorization {
    public func group(_ groupId: String) -> WorkOS.Path.Authorization.Group { .init(contract: contract, groupId: groupId) }
}
