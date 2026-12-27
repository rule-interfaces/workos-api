public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarDetectionStaleAccountDetails: Hashable, Sendable, JSON.Coded {
        public var lastActivityAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(lastActivityAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.lastActivityAt = lastActivityAt
        }
    }
}
