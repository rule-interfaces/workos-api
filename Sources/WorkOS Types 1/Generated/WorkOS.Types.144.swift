public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultObjectMetadata: Hashable, Sendable, JSON.Coded {
        public var context: [String: String]
        public var environmentId: String
        public var id: String
        public var keyId: String
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedBy: WorkOS.Actor
        public var versionId: String?

        public init(
            context: [String: String],
            environmentId: String,
            id: String,
            keyId: String,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedBy: WorkOS.Actor,
            versionId: String? = nil
        ) {
            self.context = context
            self.environmentId = environmentId
            self.id = id
            self.keyId = keyId
            self.updatedAt = updatedAt
            self.updatedBy = updatedBy
            self.versionId = versionId
        }
    }
}
