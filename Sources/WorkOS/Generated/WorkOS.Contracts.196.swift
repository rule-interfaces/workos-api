import WorkOS_Contracts_1
public import WorkOS_Types

extension WorkOS.Path.Connection {
    public struct SamlIdpSigningCert: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
        package let certificateId: String
    }
}

extension WorkOS.Path.Connection {
    public func samlIdpSigningCert(_ certificateId: String) -> WorkOS.Path.Connection.SamlIdpSigningCert { .init(contract: contract, id: id, certificateId: certificateId) }
}

extension WorkOS.Path.Connection.SamlIdpSigningCert {
    public func delete() async throws(WorkOS.Failure) { try await self.contract.connections.samlIdpSigningCerts.delete(id: self.id, certificateId: self.certificateId) }
}
