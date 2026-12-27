public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendVerificationEmailResponse: Hashable, Sendable, JSON.Coded {
        public var user: WorkOS.User

        public init(user: WorkOS.User) {
            self.user = user
        }
    }
}
