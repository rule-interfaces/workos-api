public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarChallenge: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.RadarChallenge.Object
        public var id: String
        public let type: WorkOS.RadarChallenge.TypeValue
        public var userId: String
        public var email: String
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var code: String

        public init(
            id: String,
            userId: String,
            email: String,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            code: String
        ) {
            self.id = id
            self.userId = userId
            self.email = email
            self.expiresAt = expiresAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.code = code
            self.object = .radarChallenge
            self.type = .email
        }

        private init(
            object: WorkOS.RadarChallenge.Object,
            id: String,
            type: WorkOS.RadarChallenge.TypeValue,
            userId: String,
            email: String,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            code: String
        ) {
            self.object = object
            self.id = id
            self.type = type
            self.userId = userId
            self.email = email
            self.expiresAt = expiresAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.code = code
        }
    }
}

extension WorkOS.RadarChallenge.Object {
    public var description: String { rawValue }
}

extension WorkOS.RadarChallenge.TypeValue {
    public var description: String { rawValue }
}

extension WorkOS.RadarChallenge {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case radarChallenge = "radar_challenge"
    }
}

extension WorkOS.RadarChallenge {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case email
    }
}
