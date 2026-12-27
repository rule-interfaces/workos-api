public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateConnectionKeyPair: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var cert: String

        public init(key: String, cert: String) {
            self.key = key
            self.cert = cert
        }
    }
}
