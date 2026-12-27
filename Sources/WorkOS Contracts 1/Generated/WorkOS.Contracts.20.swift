public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts1.Auth.Factors {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Enroll: Enroll.Interface, Sendable {
        public protocol Interface {
            func create(_ request: WorkOSContracts1.Auth.Factors.Enroll.Request.Create) async throws(WorkOS.Failure) -> WorkOS.AuthenticationFactorEnrolled
        }
    }
}

extension WorkOSContracts1.Auth.Factors.Enroll: HTTP.Interface {}

extension WorkOSContracts1.Auth.Factors.Enroll.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "auth/factors/enroll"
        HTTP.Body.json(WorkOSContracts1.Auth.Factors.Enroll.Request.Create.self)
    }
}

extension WorkOSContracts1.Auth.Factors.Enroll {
    public enum Request {}
}

extension WorkOSContracts1.Auth.Factors.Enroll.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var type: WorkOSContracts1.Auth.Factors.Enroll.Request.Create.TypeValue
        public var phoneNumber: String?
        public var totpIssuer: String?
        public var totpUser: String?
        public var userId: String?

        public init(type: WorkOSContracts1.Auth.Factors.Enroll.Request.Create.TypeValue, phoneNumber: String? = nil, totpIssuer: String? = nil, totpUser: String? = nil, userId: String? = nil) {
            self.type = type
            self.phoneNumber = phoneNumber
            self.totpIssuer = totpIssuer
            self.totpUser = totpUser
            self.userId = userId
        }
    }
}

extension WorkOSContracts1.Auth.Factors.Enroll.Request.Create.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "generic_otp": .genericOtp
            case "sms": .sms
            case "totp": .totp
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .genericOtp: "generic_otp"
        case .sms: "sms"
        case .totp: "totp"
        case .other(let value): value
        }
    }
}

extension WorkOSContracts1.Auth.Factors.Enroll.Request.Create {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case genericOtp
        case sms
        case totp
        case other(String)
    }
}
