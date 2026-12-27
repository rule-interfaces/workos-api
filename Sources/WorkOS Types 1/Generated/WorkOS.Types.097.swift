public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PortalLinkResponse: Hashable, Sendable, JSON.Coded {
        public var link: String

        public init(link: String) {
            self.link = link
        }
    }
}
