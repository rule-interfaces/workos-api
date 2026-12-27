public import WorkOS_Contracts_3
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path {
    public struct WebhookEndpoint: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path {
    public func webhookEndpoint(_ id: String) -> WorkOS.Path.WebhookEndpoint { .init(contract: contract, id: id) }
}

extension WorkOS.Path.WebhookEndpoint {
    public func get() async throws(WorkOS.Failure) -> WorkOS.WebhookEndpoint { try await self.contract.webhookEndpoints.get(id: self.id) }

    public func update(
        endpointUrl: String? = nil,
        status: WorkOSContracts3.WebhookEndpoints.Request.Update.Status? = nil,
        events: [WorkOSContracts3.WebhookEndpoints.Request.Update.Events]? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.WebhookEndpoint {
        try await self.contract.webhookEndpoints.update(id: self.id, WorkOSContracts3.WebhookEndpoints.Request.Update(endpointUrl: endpointUrl, status: status, events: events))
    }

    public func delete() async throws(WorkOS.Failure) { try await self.contract.webhookEndpoints.delete(id: self.id) }
}
