import WorkOS_Contracts_2
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Organization {
    public struct IssuerTrust: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
        package let issuerTrustId: String
    }
}

extension WorkOS.Path.Organization {
    public func issuerTrust(_ issuerTrustId: String) -> WorkOS.Path.Organization.IssuerTrust { .init(contract: contract, id: id, issuerTrustId: issuerTrustId) }
}

extension WorkOS.Path.Organization.IssuerTrust {
    public func get() async throws(WorkOS.Failure) -> WorkOS.IssuerTrust { try await self.contract.organizations.issuerTrusts.get(id: self.id, issuerTrustId: self.issuerTrustId) }

    public func update(enabled: Bool? = nil) async throws(WorkOS.Failure) -> WorkOS.IssuerTrust {
        try await self.contract.organizations.issuerTrusts.update(id: self.id, issuerTrustId: self.issuerTrustId, WorkOSContracts2.Organizations.IssuerTrusts.Request.Update(enabled: enabled))
    }

    public func delete() async throws(WorkOS.Failure) { try await self.contract.organizations.issuerTrusts.delete(id: self.id, issuerTrustId: self.issuerTrustId) }
}
