import WorkOS_Contracts_2
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path {
    public struct ProtectedResource: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path {
    public func protectedResource(_ id: String) -> WorkOS.Path.ProtectedResource { .init(contract: contract, id: id) }
}

extension WorkOS.Path.ProtectedResource {
    public func get() async throws(WorkOS.Failure) -> WorkOS.ProtectedResource { try await self.contract.protectedResources.get(id: self.id) }

    public func update(name: String) async throws(WorkOS.Failure) -> WorkOS.ProtectedResource {
        try await self.contract.protectedResources.update(id: self.id, WorkOSContracts2.ProtectedResources.Request.Update(name: name))
    }

    public func delete() async throws(WorkOS.Failure) { try await self.contract.protectedResources.delete(id: self.id) }
}
