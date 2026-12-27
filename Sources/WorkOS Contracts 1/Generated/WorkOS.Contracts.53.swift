public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts1.Connections {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SamlSpEncryptionCerts: SamlSpEncryptionCerts.Interface, Sendable {
        public protocol Interface {
            func list(id: String) async throws(WorkOS.Failure) -> WorkOS.SamlSpEncryptionCertificateList
            func create(id: String) async throws(WorkOS.Failure) -> WorkOS.SamlSpEncryptionCertificate
            func delete(id: String, certificateId: String) async throws(WorkOS.Failure)
        }
    }
}

extension WorkOSContracts1.Connections.SamlSpEncryptionCerts: HTTP.Interface {}

extension WorkOSContracts1.Connections.SamlSpEncryptionCerts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "connections"
        \.id
        "saml_sp_encryption_certs"
    }
}

extension WorkOSContracts1.Connections.SamlSpEncryptionCerts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "connections"
        \.id
        "saml_sp_encryption_certs"
    }
}

extension WorkOSContracts1.Connections.SamlSpEncryptionCerts.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "connections"
        \.id
        "saml_sp_encryption_certs"
        \.certificateId
    }
}
