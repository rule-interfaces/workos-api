import WorkOS_Contracts_1
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Connection {
    public struct SamlIdpSigningCerts: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.Connection {
    public var samlIdpSigningCerts: WorkOS.Path.Connection.SamlIdpSigningCerts { .init(contract: contract, id: id) }
}

extension WorkOS.Path.Connection.SamlIdpSigningCerts {
    public func list() async throws(WorkOS.Failure) -> WorkOS.SamlIdpSigningCertificateList { try await self.contract.connections.samlIdpSigningCerts.list(id: self.id) }

    public func create(value: String) async throws(WorkOS.Failure) -> WorkOS.SamlIdpSigningCertificate {
        try await self.contract.connections.samlIdpSigningCerts.create(id: self.id, WorkOSContracts1.Connections.SamlIdpSigningCerts.Request.Create(value: value))
    }
}
