public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationFactorEnrolled: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.AuthenticationFactorEnrolled.Object
        public var id: String
        public var type: WorkOS.AuthenticationFactorEnrolled.TypeValue
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var userId: String?
        public var sms: WorkOS.AuthenticationFactorEnrolled.Sms?
        public var lastVerifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var totp: WorkOS.AuthenticationFactorEnrolled.Totp?

        public init(
            id: String,
            type: WorkOS.AuthenticationFactorEnrolled.TypeValue,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            userId: String? = nil,
            sms: WorkOS.AuthenticationFactorEnrolled.Sms? = nil,
            lastVerifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            totp: WorkOS.AuthenticationFactorEnrolled.Totp? = nil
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
            object: WorkOS.AuthenticationFactorEnrolled.Object,
            id: String,
            type: WorkOS.AuthenticationFactorEnrolled.TypeValue,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            userId: String?,
            sms: WorkOS.AuthenticationFactorEnrolled.Sms?,
            lastVerifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            totp: WorkOS.AuthenticationFactorEnrolled.Totp?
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

extension WorkOS.AuthenticationFactorEnrolled.Object {
    public var description: String { rawValue }
}

extension WorkOS.AuthenticationFactorEnrolled.TypeValue {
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

extension WorkOS.AuthenticationFactorEnrolled {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case authenticationFactor = "authentication_factor"
    }
}

extension WorkOS.AuthenticationFactorEnrolled {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case genericOtp
        case sms
        case totp
        case webauthn
        case other(String)
    }
}

extension WorkOS.AuthenticationFactorEnrolled {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Sms: Hashable, Sendable, JSON.Coded {
        public var phoneNumber: String

        public init(phoneNumber: String) {
            self.phoneNumber = phoneNumber
        }
    }
}

extension WorkOS.AuthenticationFactorEnrolled {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Totp: Hashable, Sendable, JSON.Coded {
        public var issuer: String
        public var user: String
        public var secret: String
        public var qrCode: String
        public var uri: String

        public init(issuer: String, user: String, secret: String, qrCode: String, uri: String) {
            self.issuer = issuer
            self.user = user
            self.secret = secret
            self.qrCode = qrCode
            self.uri = uri
        }
    }
}
