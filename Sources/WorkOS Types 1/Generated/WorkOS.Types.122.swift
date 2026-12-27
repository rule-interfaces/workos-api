public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SendRadarSmsChallengeResponse: Hashable, Sendable, JSON.Coded {
        public var verificationId: String
        public var phoneNumber: String

        public init(verificationId: String, phoneNumber: String) {
            self.verificationId = verificationId
            self.phoneNumber = phoneNumber
        }
    }
}
