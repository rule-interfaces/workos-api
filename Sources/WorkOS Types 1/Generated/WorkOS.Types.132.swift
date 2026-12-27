public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserAuthenticationFactorEnrollResponse: Hashable, Sendable, JSON.Coded {
        public var authenticationFactor: WorkOS.AuthenticationFactorEnrolled
        public var authenticationChallenge: WorkOS.AuthenticationChallenge

        public init(authenticationFactor: WorkOS.AuthenticationFactorEnrolled, authenticationChallenge: WorkOS.AuthenticationChallenge) {
            self.authenticationFactor = authenticationFactor
            self.authenticationChallenge = authenticationChallenge
        }
    }
}
