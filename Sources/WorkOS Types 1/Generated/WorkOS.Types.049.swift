public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateConnectionSamlOptions: Hashable, Sendable, JSON.Coded {
        public var idpMetadataUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var acsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var spEntityId: String?
        public var idpEntityId: String?
        public var idpSsoUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var idpSigningCerts: [String]?
        public var spSigningKeyPair: WorkOS.CreateConnectionKeyPair?
        public var spEncryptionKeyPairs: [WorkOS.CreateConnectionKeyPair]?

        public init(
            idpMetadataUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            acsUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            spEntityId: String? = nil,
            idpEntityId: String? = nil,
            idpSsoUrl: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            idpSigningCerts: [String]? = nil,
            spSigningKeyPair: WorkOS.CreateConnectionKeyPair? = nil,
            spEncryptionKeyPairs: [WorkOS.CreateConnectionKeyPair]? = nil
        ) {
            self.idpMetadataUrl = idpMetadataUrl
            self.acsUrl = acsUrl
            self.spEntityId = spEntityId
            self.idpEntityId = idpEntityId
            self.idpSsoUrl = idpSsoUrl
            self.idpSigningCerts = idpSigningCerts
            self.spSigningKeyPair = spSigningKeyPair
            self.spEncryptionKeyPairs = spEncryptionKeyPairs
        }
    }
}
