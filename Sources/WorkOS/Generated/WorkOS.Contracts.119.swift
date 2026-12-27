public import WorkOS_Types

extension WorkOS.Path.UserManagement.Invitations {
    public struct ByToken: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.UserManagement.Invitations {
    public var byToken: WorkOS.Path.UserManagement.Invitations.ByToken { .init(contract: contract) }
}
