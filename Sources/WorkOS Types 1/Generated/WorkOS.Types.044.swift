public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SamlSpEncryptionCertificateList: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.SamlSpEncryptionCertificateList.Object
        public var data: [WorkOS.SamlSpEncryptionCertificate]

        public init(data: [WorkOS.SamlSpEncryptionCertificate]) {
            self.data = data
            self.object = .list
        }

        private init(object: WorkOS.SamlSpEncryptionCertificateList.Object, data: [WorkOS.SamlSpEncryptionCertificate]) {
            self.object = object
            self.data = data
        }
    }
}

extension WorkOS.SamlSpEncryptionCertificateList.Object {
    public var description: String { rawValue }
}

extension WorkOS.SamlSpEncryptionCertificateList {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
