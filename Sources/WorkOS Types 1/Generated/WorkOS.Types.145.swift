public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteVaultObjectResponse: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var success: Bool

        public init(name: String, success: Bool) {
            self.name = name
            self.success = success
        }
    }
}
