public import WorkOS_Types

extension WorkOS.Path.UserManagement {
    public struct EmailVerification: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.UserManagement {
    public var emailVerification: WorkOS.Path.UserManagement.EmailVerification { .init(contract: contract) }
}
