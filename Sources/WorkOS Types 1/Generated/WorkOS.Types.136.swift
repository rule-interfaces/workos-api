public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateDataKeyResponse: Hashable, Sendable, JSON.Coded {
        public var context: [String: String]
        public var dataKey: String
        public var encryptedKeys: String
        public var id: String

        public init(context: [String: String], dataKey: String, encryptedKeys: String, id: String) {
            self.context = context
            self.dataKey = dataKey
            self.encryptedKeys = encryptedKeys
            self.id = id
        }
    }
}
