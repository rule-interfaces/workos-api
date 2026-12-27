public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentCredentialValidation: Hashable, Sendable, JSON.Coded {
        public var valid: Bool
        public var registrationId: String?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(valid: Bool, registrationId: String? = nil, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.valid = valid
            self.registrationId = registrationId
            self.expiresAt = expiresAt
        }
    }
}
