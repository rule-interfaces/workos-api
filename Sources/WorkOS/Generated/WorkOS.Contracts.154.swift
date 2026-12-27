public import WorkOS_Types

extension WorkOS.Path.UserManagement.User {
    public struct EmailChange: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.UserManagement.User {
    public var emailChange: WorkOS.Path.UserManagement.User.EmailChange { .init(contract: contract, id: id) }
}
