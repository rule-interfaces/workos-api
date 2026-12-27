public import WorkOS_Contracts_3
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path {
    public struct WebhookEndpoints: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path {
    public var webhookEndpoints: WorkOS.Path.WebhookEndpoints { .init(contract: contract) }
}

extension WorkOS.Path.WebhookEndpoints {
    public func list(
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts3.WebhookEndpoints.Request.ListQuery.Order? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.WebhookEndpointList {
        try await self.contract.webhookEndpoints.list(WorkOSContracts3.WebhookEndpoints.Request.ListQuery(before: before, after: after, limit: limit, order: order))
    }

    public func create(endpointUrl: String, events: [WorkOSContracts3.WebhookEndpoints.Request.Create.Events]) async throws(WorkOS.Failure) -> WorkOS.WebhookEndpoint {
        try await self.contract.webhookEndpoints.create(WorkOSContracts3.WebhookEndpoints.Request.Create(endpointUrl: endpointUrl, events: events))
    }
}
