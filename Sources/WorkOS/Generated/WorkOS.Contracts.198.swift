import WorkOS_Contracts_1
public import WorkOS_Types

extension WorkOS.Path.Connection {
    public struct SamlSpSigningCertStep: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
        package let certificateId: String
    }
}

extension WorkOS.Path.Connection {
    public func samlSpSigningCert(_ certificateId: String) -> WorkOS.Path.Connection.SamlSpSigningCertStep { .init(contract: contract, id: id, certificateId: certificateId) }
}

extension WorkOS.Path.Connection.SamlSpSigningCertStep {
    public func delete() async throws(WorkOS.Failure) { try await self.contract.connections.samlSpSigningCert.delete(id: self.id, certificateId: self.certificateId) }
}
