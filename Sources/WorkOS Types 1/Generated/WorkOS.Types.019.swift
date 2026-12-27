public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationFactor: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.AuthenticationFactor.Object
        public var id: String
        public var type: WorkOS.AuthenticationFactor.TypeValue
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var userId: String?
        public var sms: WorkOS.AuthenticationFactor.Sms?
        public var lastVerifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var totp: WorkOS.AuthenticationFactor.Totp?

        public init(
            id: String,
            type: WorkOS.AuthenticationFactor.TypeValue,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            userId: String? = nil,
            sms: WorkOS.AuthenticationFactor.Sms? = nil,
            lastVerifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            totp: WorkOS.AuthenticationFactor.Totp? = nil
        ) {
            self.id = id
            self.type = type
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.userId = userId
            self.sms = sms
            self.lastVerifiedAt = lastVerifiedAt
            self.totp = totp
            self.object = .authenticationFactor
        }

        private init(
            object: WorkOS.AuthenticationFactor.Object,
            id: String,
            type: WorkOS.AuthenticationFactor.TypeValue,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            userId: String?,
            sms: WorkOS.AuthenticationFactor.Sms?,
            lastVerifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            totp: WorkOS.AuthenticationFactor.Totp?
        ) {
            self.object = object
            self.id = id
            self.type = type
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.userId = userId
            self.sms = sms
            self.lastVerifiedAt = lastVerifiedAt
            self.totp = totp
        }
    }
}

extension WorkOS.AuthenticationFactor.Object {
    public var description: String { rawValue }
}

extension WorkOS.AuthenticationFactor.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "generic_otp": .genericOtp
            case "sms": .sms
            case "totp": .totp
            case "webauthn": .webauthn
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .genericOtp: "generic_otp"
        case .sms: "sms"
        case .totp: "totp"
        case .webauthn: "webauthn"
        case .other(let value): value
        }
    }
}

extension WorkOS.AuthenticationFactor {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case authenticationFactor = "authentication_factor"
    }
}

extension WorkOS.AuthenticationFactor {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case genericOtp
        case sms
        case totp
        case webauthn
        case other(String)
    }
}

extension WorkOS.AuthenticationFactor {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sms: Hashable, Sendable, JSON.Coded {
        public var phoneNumber: String

        public init(phoneNumber: String) {
            self.phoneNumber = phoneNumber
        }
    }
}

extension WorkOS.AuthenticationFactor {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Totp: Hashable, Sendable, JSON.Coded {
        public var issuer: String
        public var user: String

        public init(issuer: String, user: String) {
            self.issuer = issuer
            self.user = user
        }
    }
}
