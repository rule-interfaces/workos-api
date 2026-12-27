public import WorkOS_Types

extension WorkOS.Path.UserManagement.User {
    public struct EmailVerification: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.UserManagement.User {
    public var emailVerification: WorkOS.Path.UserManagement.User.EmailVerification { .init(contract: contract, id: id) }
}
