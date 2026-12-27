import WorkOS_Contracts_1
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Connection {
    public struct SamlSpEncryptionCerts: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.Connection {
    public var samlSpEncryptionCerts: WorkOS.Path.Connection.SamlSpEncryptionCerts { .init(contract: contract, id: id) }
}

extension WorkOS.Path.Connection.SamlSpEncryptionCerts {
    public func list() async throws(WorkOS.Failure) -> WorkOS.SamlSpEncryptionCertificateList { try await self.contract.connections.samlSpEncryptionCerts.list(id: self.id) }

    public func create() async throws(WorkOS.Failure) -> WorkOS.SamlSpEncryptionCertificate { try await self.contract.connections.samlSpEncryptionCerts.create(id: self.id) }
}
