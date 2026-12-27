public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts1.Connections {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct SamlIdpSigningCerts: SamlIdpSigningCerts.Interface, Sendable {
        public protocol Interface {
            func list(id: String) async throws(WorkOS.Failure) -> WorkOS.SamlIdpSigningCertificateList
            func create(id: String, _ request: WorkOSContracts1.Connections.SamlIdpSigningCerts.Request.Create) async throws(WorkOS.Failure) -> WorkOS.SamlIdpSigningCertificate
            func delete(id: String, certificateId: String) async throws(WorkOS.Failure)
        }
    }
}

extension WorkOSContracts1.Connections.SamlIdpSigningCerts: HTTP.Interface {}

extension WorkOSContracts1.Connections.SamlIdpSigningCerts.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "connections"
        \.id
        "saml_idp_signing_certs"
    }
}

extension WorkOSContracts1.Connections.SamlIdpSigningCerts.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "connections"
        \.id
        "saml_idp_signing_certs"
        HTTP.Body.json(WorkOSContracts1.Connections.SamlIdpSigningCerts.Request.Create.self)
    }
}

extension WorkOSContracts1.Connections.SamlIdpSigningCerts.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "connections"
        \.id
        "saml_idp_signing_certs"
        \.certificateId
    }
}

extension WorkOSContracts1.Connections.SamlIdpSigningCerts {
    public enum Request {}
}

extension WorkOSContracts1.Connections.SamlIdpSigningCerts.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var value: String

        public init(value: String) {
            self.value = value
        }
    }
}
