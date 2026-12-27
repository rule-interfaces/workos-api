public import WorkOS_Contracts_1
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Agents {
    public struct Blueprints: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.Agents {
    public var blueprints: WorkOS.Path.Agents.Blueprints { .init(contract: contract) }
}

extension WorkOS.Path.Agents.Blueprints {
    public func list(
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts1.Agents.Blueprints.Request.ListQuery.Order? = nil
    ) async throws(WorkOS.Failure) -> WorkOSContracts1.Agents.Blueprints.Reply.List {
        try await self.contract.agents.blueprints.list(WorkOSContracts1.Agents.Blueprints.Request.ListQuery(before: before, after: after, limit: limit, order: order))
    }

    public func create(
        name: String,
        description: String? = nil,
        permissionsEnforcement: WorkOSContracts1.Agents.Blueprints.Request.Create.PermissionsEnforcement? = nil,
        allowedAuthMethods: [WorkOSContracts1.Agents.Blueprints.Request.Create.AllowedAuthMethods]? = nil,
        permissions: [WorkOSContracts1.Agents.Blueprints.Request.Create.Permissions]? = nil,
        connectors: [WorkOSContracts1.Agents.Blueprints.Request.Create.Connectors]? = nil,
        invocableBy: WorkOSContracts1.Agents.Blueprints.Request.Create.InvocableBy? = nil,
        invocableAs: WorkOSContracts1.Agents.Blueprints.Request.Create.InvocableAs? = nil,
        sessionSettings: WorkOSContracts1.Agents.Blueprints.Request.Create.SessionSettings? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.AgentBlueprint {
        try await self.contract.agents.blueprints.create(
            WorkOSContracts1.Agents.Blueprints.Request.Create(
                name: name,
                description: description,
                permissionsEnforcement: permissionsEnforcement,
                allowedAuthMethods: allowedAuthMethods,
                permissions: permissions,
                connectors: connectors,
                invocableBy: invocableBy,
                invocableAs: invocableAs,
                sessionSettings: sessionSettings
            )
        )
    }
}
