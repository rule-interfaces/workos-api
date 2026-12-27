public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteVaultKeyResponse: Hashable, Sendable, JSON.Coded {
        public var scheduledDeletion: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var success: Bool

        public init(scheduledDeletion: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, success: Bool) {
            self.scheduledDeletion = scheduledDeletion
            self.success = success
        }
    }
}
