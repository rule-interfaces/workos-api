public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CorsOriginResponse: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.CorsOriginResponse.Object
        public var id: String
        public var origin: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(id: String, origin: String, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.id = id
            self.origin = origin
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.object = .corsOrigin
        }

        private init(
            object: WorkOS.CorsOriginResponse.Object,
            id: String,
            origin: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.object = object
            self.id = id
            self.origin = origin
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension WorkOS.CorsOriginResponse.Object {
    public var description: String { rawValue }
}

extension WorkOS.CorsOriginResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case corsOrigin = "cors_origin"
    }
}
