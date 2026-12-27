import WorkOS_Contracts_3
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.UserManagement {
    public struct EmailVerificationStep: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.UserManagement {
    public func emailVerification(_ id: String) -> WorkOS.Path.UserManagement.EmailVerificationStep { .init(contract: contract, id: id) }
}

extension WorkOS.Path.UserManagement.EmailVerificationStep {
    public func get() async throws(WorkOS.Failure) -> WorkOS.EmailVerification { try await self.contract.userManagement.emailVerification.get(id: self.id) }
}
