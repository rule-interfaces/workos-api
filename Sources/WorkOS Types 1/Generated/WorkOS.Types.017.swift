public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationChallengeVerifyResponse: Hashable, Sendable, JSON.Coded {
        public var challenge: WorkOS.AuthenticationChallenge
        public var valid: Bool

        public init(challenge: WorkOS.AuthenticationChallenge, valid: Bool) {
            self.challenge = challenge
            self.valid = valid
        }
    }
}
