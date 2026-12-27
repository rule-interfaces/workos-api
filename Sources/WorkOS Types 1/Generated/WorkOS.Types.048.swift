public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateConnectionAttributeMaps: Hashable, Sendable, JSON.Coded {
        public var standardAttributes: WorkOS.CreateConnectionStandardAttributes?
        public var customAttributes: [String: String]?

        public init(standardAttributes: WorkOS.CreateConnectionStandardAttributes? = nil, customAttributes: [String: String]? = nil) {
            self.standardAttributes = standardAttributes
            self.customAttributes = customAttributes
        }
    }
}
