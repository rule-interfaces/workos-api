public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchConnectionAttributeMaps: Hashable, Sendable, JSON.Coded {
        public var standardAttributes: WorkOS.PatchConnectionStandardAttributes?
        public var customAttributes: [String: String?]?

        public init(standardAttributes: WorkOS.PatchConnectionStandardAttributes? = nil, customAttributes: [String: String?]? = nil) {
            self.standardAttributes = standardAttributes
            self.customAttributes = customAttributes
        }
    }
}
