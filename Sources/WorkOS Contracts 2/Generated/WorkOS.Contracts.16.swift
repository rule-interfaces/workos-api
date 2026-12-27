public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct OrganizationDomains: OrganizationDomains.Interface, Sendable {
        public protocol Interface {
            func create(_ request: WorkOSContracts2.OrganizationDomains.Request.Create) async throws(WorkOS.Failure) -> WorkOSContracts2.OrganizationDomains.Reply.Create
            func get(id: String) async throws(WorkOS.Failure) -> WorkOS.OrganizationDomainStandAlone
            func delete(id: String) async throws(WorkOS.Failure)
            func verify(id: String) async throws(WorkOS.Failure) -> WorkOS.OrganizationDomainStandAlone
        }
    }
}

extension WorkOSContracts2.OrganizationDomains: HTTP.Interface {}

extension WorkOSContracts2.OrganizationDomains.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "organization_domains"
        HTTP.Body.json(WorkOSContracts2.OrganizationDomains.Request.Create.self)
    }
}

extension WorkOSContracts2.OrganizationDomains.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "organization_domains"
        \.id
    }
}

extension WorkOSContracts2.OrganizationDomains.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "organization_domains"
        \.id
    }
}

extension WorkOSContracts2.OrganizationDomains.Verify: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "organization_domains"
        \.id
        "verify"
    }
}

extension WorkOSContracts2.OrganizationDomains {
    public enum Request {}
}

extension WorkOSContracts2.OrganizationDomains.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var organizationId: String

        public init(domain: String, organizationId: String) {
            self.domain = domain
            self.organizationId = organizationId
        }
    }
}

extension WorkOSContracts2.OrganizationDomains {
    public enum Reply {}
}

extension WorkOSContracts2.OrganizationDomains.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public let object: WorkOSContracts2.OrganizationDomains.Reply.Create.Object
        public var id: String
        public var organizationId: String
        public var domain: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var state: WorkOSContracts2.OrganizationDomains.Reply.Create.State?
        public var verificationPrefix: String?
        public var verificationToken: String?
        public var verificationStrategy: WorkOSContracts2.OrganizationDomains.Reply.Create.VerificationStrategy?

        public init(
            id: String,
            organizationId: String,
            domain: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: WorkOSContracts2.OrganizationDomains.Reply.Create.State? = nil,
            verificationPrefix: String? = nil,
            verificationToken: String? = nil,
            verificationStrategy: WorkOSContracts2.OrganizationDomains.Reply.Create.VerificationStrategy? = nil
        ) {
            self.id = id
            self.organizationId = organizationId
            self.domain = domain
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.state = state
            self.verificationPrefix = verificationPrefix
            self.verificationToken = verificationToken
            self.verificationStrategy = verificationStrategy
            self.object = .organizationDomain
        }

        private init(
            object: WorkOSContracts2.OrganizationDomains.Reply.Create.Object,
            id: String,
            organizationId: String,
            domain: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: WorkOSContracts2.OrganizationDomains.Reply.Create.State?,
            verificationPrefix: String?,
            verificationToken: String?,
            verificationStrategy: WorkOSContracts2.OrganizationDomains.Reply.Create.VerificationStrategy?
        ) {
            self.object = object
            self.id = id
            self.organizationId = organizationId
            self.domain = domain
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.state = state
            self.verificationPrefix = verificationPrefix
            self.verificationToken = verificationToken
            self.verificationStrategy = verificationStrategy
        }
    }
}

extension WorkOSContracts2.OrganizationDomains.Reply.Create.Object {
    public var description: String { rawValue }
}

extension WorkOSContracts2.OrganizationDomains.Reply.Create.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "failed": .failed
            case "legacy_verified": .legacyVerified
            case "pending": .pending
            case "unverified": .unverified
            case "verified": .verified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .failed: "failed"
        case .legacyVerified: "legacy_verified"
        case .pending: "pending"
        case .unverified: "unverified"
        case .verified: "verified"
        case .other(let value): value
        }
    }
}

extension WorkOSContracts2.OrganizationDomains.Reply.Create.VerificationStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "dns": .dns
            case "manual": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dns: "dns"
        case .manual: "manual"
        case .other(let value): value
        }
    }
}

extension WorkOSContracts2.OrganizationDomains.Reply.Create {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationDomain = "organization_domain"
    }
}

extension WorkOSContracts2.OrganizationDomains.Reply.Create {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failed
        case legacyVerified
        case pending
        case unverified
        case verified
        case other(String)
    }
}

extension WorkOSContracts2.OrganizationDomains.Reply.Create {
    public enum VerificationStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dns
        case manual
        case other(String)
    }
}
