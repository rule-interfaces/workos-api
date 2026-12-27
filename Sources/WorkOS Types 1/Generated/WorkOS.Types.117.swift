public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SlimRole: Hashable, Sendable, JSON.Coded {
        public var slug: String

        public init(slug: String) {
            self.slug = slug
        }
    }
}
