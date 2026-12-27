public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SamlIdpSigningCertificate: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.SamlIdpSigningCertificate.Object
        public var id: String
        public var value: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var notBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var notAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            value: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            notBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            notAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.value = value
            self.createdAt = createdAt
            self.notBefore = notBefore
            self.notAfter = notAfter
            self.object = .samlIdpSigningCertificate
        }

        private init(
            object: WorkOS.SamlIdpSigningCertificate.Object,
            id: String,
            value: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            notBefore: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            notAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.object = object
            self.id = id
            self.value = value
            self.createdAt = createdAt
            self.notBefore = notBefore
            self.notAfter = notAfter
        }
    }
}

extension WorkOS.SamlIdpSigningCertificate.Object {
    public var description: String { rawValue }
}

extension WorkOS.SamlIdpSigningCertificate {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case samlIdpSigningCertificate = "saml_idp_signing_certificate"
    }
}
