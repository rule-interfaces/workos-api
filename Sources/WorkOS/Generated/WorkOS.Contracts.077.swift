public import WorkOS_Contracts_1
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path {
    public struct Connections: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path {
    public var connections: WorkOS.Path.Connections { .init(contract: contract) }
}

extension WorkOS.Path.Connections {
    public func list(
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts1.Connections.Request.ListQuery.Order? = nil,
        connectionType: WorkOSContracts1.Connections.Request.ListQuery.ConnectionType? = nil,
        domain: String? = nil,
        organizationId: String? = nil,
        search: String? = nil,
        state: WorkOSContracts1.Connections.Request.ListQuery.State? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.ConnectionList {
        try await self.contract.connections.list(
            WorkOSContracts1.Connections.Request.ListQuery(
                before: before,
                after: after,
                limit: limit,
                order: order,
                connectionType: connectionType,
                domain: domain,
                organizationId: organizationId,
                search: search,
                state: state
            )
        )
    }

    public func create(
        organizationId: String,
        name: String? = nil,
        externalId: String? = nil,
        connectionType: String? = nil,
        attributeMaps: WorkOS.CreateConnectionAttributeMaps? = nil,
        samlOptions: WorkOS.CreateConnectionSamlOptions? = nil,
        oidcOptions: WorkOS.CreateConnectionOidcOptions? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.Connection {
        try await self.contract.connections.create(
            WorkOSContracts1.Connections.Request.Create(
                organizationId: organizationId,
                name: name,
                externalId: externalId,
                connectionType: connectionType,
                attributeMaps: attributeMaps,
                samlOptions: samlOptions,
                oidcOptions: oidcOptions
            )
        )
    }
}
