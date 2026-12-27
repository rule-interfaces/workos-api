import WorkOS_Contracts_1
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Agents {
    public struct Registration: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.Agents {
    public func registration(_ id: String) -> WorkOS.Path.Agents.Registration { .init(contract: contract, id: id) }
}

extension WorkOS.Path.Agents.Registration {
    public func get() async throws(WorkOS.Failure) -> WorkOS.AgentRegistration { try await self.contract.agents.registrations.get(id: self.id) }

    public func revoke() async throws(WorkOS.Failure) -> WorkOS.AgentRegistration { try await self.contract.agents.registrations.revoke(id: self.id) }
}
