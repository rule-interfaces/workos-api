import WorkOS_Contracts_1
public import WorkOS_Types

extension WorkOS.Path.Connection {
    public struct SamlSpEncryptionCert: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
        package let certificateId: String
    }
}

extension WorkOS.Path.Connection {
    public func samlSpEncryptionCert(_ certificateId: String) -> WorkOS.Path.Connection.SamlSpEncryptionCert { .init(contract: contract, id: id, certificateId: certificateId) }
}

extension WorkOS.Path.Connection.SamlSpEncryptionCert {
    public func delete() async throws(WorkOS.Failure) { try await self.contract.connections.samlSpEncryptionCerts.delete(id: self.id, certificateId: self.certificateId) }
}
