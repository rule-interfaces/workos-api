import WorkOS_Contracts_1
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Connection {
    public struct SamlSpSigningCert: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.Connection {
    public var samlSpSigningCert: WorkOS.Path.Connection.SamlSpSigningCert { .init(contract: contract, id: id) }
}

extension WorkOS.Path.Connection.SamlSpSigningCert {
    public func get() async throws(WorkOS.Failure) -> WorkOS.SamlSpSigningCertificate { try await self.contract.connections.samlSpSigningCert.get(id: self.id) }

    public func create() async throws(WorkOS.Failure) -> WorkOS.SamlSpSigningCertificate { try await self.contract.connections.samlSpSigningCert.create(id: self.id) }
}
