public import HTTP
public import HTTP_Router_Reply
import WorkOS_Contracts_2
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path {
    public struct Organization: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path {
    public func organization(_ id: String) -> WorkOS.Path.Organization { .init(contract: contract, id: id) }
}

extension WorkOS.Path.Organization {
    public func get() async throws(WorkOS.Failure) -> WorkOS.Organization { try await self.contract.organizations.get(id: self.id) }

    public func update(
        name: String? = nil,
        allowProfilesOutsideOrganization: Bool? = nil,
        domains: [String]? = nil,
        domainData: [WorkOS.OrganizationDomainData]? = nil,
        stripeCustomerId: String? = nil,
        metadata: [String: String]? = nil,
        externalId: String? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.Organization {
        try await self.contract.organizations.update(
            id: self.id,
            WorkOSContracts2.Organizations.Request.Update(
                name: name,
                allowProfilesOutsideOrganization: allowProfilesOutsideOrganization,
                domains: domains,
                domainData: domainData,
                stripeCustomerId: stripeCustomerId,
                metadata: metadata,
                externalId: externalId
            )
        )
    }

    public func delete() async throws(WorkOS.Failure) { _ = try await self.contract.organizations.delete(id: self.id) }

    public func deleteReply() async throws(WorkOS.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing> { try await self.contract.organizations.delete(id: self.id) }
}
