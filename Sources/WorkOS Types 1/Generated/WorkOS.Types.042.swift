public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SamlIdpSigningCertificateList: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.SamlIdpSigningCertificateList.Object
        public var data: [WorkOS.SamlIdpSigningCertificate]

        public init(data: [WorkOS.SamlIdpSigningCertificate]) {
            self.data = data
            self.object = .list
        }

        private init(object: WorkOS.SamlIdpSigningCertificateList.Object, data: [WorkOS.SamlIdpSigningCertificate]) {
            self.object = object
            self.data = data
        }
    }
}

extension WorkOS.SamlIdpSigningCertificateList.Object {
    public var description: String { rawValue }
}

extension WorkOS.SamlIdpSigningCertificateList {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
