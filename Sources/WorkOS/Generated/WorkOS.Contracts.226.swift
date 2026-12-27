public import WorkOS_Contracts_2
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Organization {
    public struct IssuerTrusts: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.Organization {
    public var issuerTrusts: WorkOS.Path.Organization.IssuerTrusts { .init(contract: contract, id: id) }
}

extension WorkOS.Path.Organization.IssuerTrusts {
    public func list() async throws(WorkOS.Failure) -> WorkOS.IssuerTrustList { try await self.contract.organizations.issuerTrusts.list(id: self.id) }

    public func create(type: WorkOSContracts2.Organizations.IssuerTrusts.Request.Create.TypeValue, issuer: String) async throws(WorkOS.Failure) -> WorkOS.IssuerTrust {
        try await self.contract.organizations.issuerTrusts.create(id: self.id, WorkOSContracts2.Organizations.IssuerTrusts.Request.Create(type: type, issuer: issuer))
    }
}
