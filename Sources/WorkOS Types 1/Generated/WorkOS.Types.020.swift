public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationChallenge: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.AuthenticationChallenge.Object
        public var id: String
        public var authenticationFactorId: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var code: String?

        public init(
            id: String,
            authenticationFactorId: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            code: String? = nil
        ) {
            self.id = id
            self.authenticationFactorId = authenticationFactorId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.expiresAt = expiresAt
            self.code = code
            self.object = .authenticationChallenge
        }

        private init(
            object: WorkOS.AuthenticationChallenge.Object,
            id: String,
            authenticationFactorId: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            code: String?
        ) {
            self.object = object
            self.id = id
            self.authenticationFactorId = authenticationFactorId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.expiresAt = expiresAt
            self.code = code
        }
    }
}

extension WorkOS.AuthenticationChallenge.Object {
    public var description: String { rawValue }
}

extension WorkOS.AuthenticationChallenge {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case authenticationChallenge = "authentication_challenge"
    }
}
