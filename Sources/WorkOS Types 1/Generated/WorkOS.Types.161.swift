public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultKeyRotation: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool
        public var nextRotation: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var rotationPeriod: Int64?

        public init(enabled: Bool, nextRotation: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, rotationPeriod: Int64? = nil) {
            self.enabled = enabled
            self.nextRotation = nextRotation
            self.rotationPeriod = rotationPeriod
        }
    }
}
