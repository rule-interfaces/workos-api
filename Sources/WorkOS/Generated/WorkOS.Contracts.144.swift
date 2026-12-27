import WorkOS_Contracts_3
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.UserManagement {
    public struct MagicAuthStep: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.UserManagement {
    public func magicAuth(_ id: String) -> WorkOS.Path.UserManagement.MagicAuthStep { .init(contract: contract, id: id) }
}

extension WorkOS.Path.UserManagement.MagicAuthStep {
    public func get() async throws(WorkOS.Failure) -> WorkOS.MagicAuth { try await self.contract.userManagement.magicAuth.get(id: self.id) }
}
