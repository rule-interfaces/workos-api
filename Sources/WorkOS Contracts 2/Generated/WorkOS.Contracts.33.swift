public import Coder
public import Email
import Email_JSON
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts2.Portal {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct GenerateLink: GenerateLink.Interface, Sendable {
        public protocol Interface {
            func create(_ request: WorkOSContracts2.Portal.GenerateLink.Request.Create) async throws(WorkOS.Failure) -> WorkOS.PortalLinkResponse
        }
    }
}

extension WorkOSContracts2.Portal.GenerateLink: HTTP.Interface {}

extension WorkOSContracts2.Portal.GenerateLink.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "portal/generate_link"
        HTTP.Body.json(WorkOSContracts2.Portal.GenerateLink.Request.Create.self)
    }
}

extension WorkOSContracts2.Portal.GenerateLink {
    public enum Request {}
}

extension WorkOSContracts2.Portal.GenerateLink.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var organization: String
        public var returnUrl: String?
        public var successUrl: String?
        public var externalUserId: String?
        public var intent: WorkOSContracts2.Portal.GenerateLink.Request.Create.Intent?
        public var itContactEmails: [Coder::Coder.Text<Email::Email.Address>]?

        public init(
            organization: String,
            returnUrl: String? = nil,
            successUrl: String? = nil,
            externalUserId: String? = nil,
            intent: WorkOSContracts2.Portal.GenerateLink.Request.Create.Intent? = nil,
            itContactEmails: [Coder::Coder.Text<Email::Email.Address>]? = nil
        ) {
            self.organization = organization
            self.returnUrl = returnUrl
            self.successUrl = successUrl
            self.externalUserId = externalUserId
            self.intent = intent
            self.itContactEmails = itContactEmails
        }
    }
}

extension WorkOSContracts2.Portal.GenerateLink.Request.Create.Intent {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "sso": .sso
            case "dsync": .dsync
            case "audit_logs": .auditLogs
            case "log_streams": .logStreams
            case "domain_verification": .domainVerification
            case "certificate_renewal": .certificateRenewal
            case "bring_your_own_key": .bringYourOwnKey
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sso: "sso"
        case .dsync: "dsync"
        case .auditLogs: "audit_logs"
        case .logStreams: "log_streams"
        case .domainVerification: "domain_verification"
        case .certificateRenewal: "certificate_renewal"
        case .bringYourOwnKey: "bring_your_own_key"
        case .other(let value): value
        }
    }
}

extension WorkOSContracts2.Portal.GenerateLink.Request.Create {
    public enum Intent: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sso
        case dsync
        case auditLogs
        case logStreams
        case domainVerification
        case certificateRenewal
        case bringYourOwnKey
        case other(String)
    }
}
