public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultObjectVersion: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var currentVersion: Bool
        public var etag: String
        public var id: String
        public var size: Int64

        public init(createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, currentVersion: Bool, etag: String, id: String, size: Int64) {
            self.createdAt = createdAt
            self.currentVersion = currentVersion
            self.etag = etag
            self.id = id
            self.size = size
        }
    }
}
