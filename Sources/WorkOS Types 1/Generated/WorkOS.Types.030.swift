public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizationCheck: Hashable, Sendable, JSON.Coded {
        public var authorized: Bool

        public init(authorized: Bool) {
            self.authorized = authorized
        }
    }
}
