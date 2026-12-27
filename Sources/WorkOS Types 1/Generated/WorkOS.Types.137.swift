public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DecryptResponse: Hashable, Sendable, JSON.Coded {
        public var dataKey: String
        public var id: String

        public init(dataKey: String, id: String) {
            self.dataKey = dataKey
            self.id = id
        }
    }
}
