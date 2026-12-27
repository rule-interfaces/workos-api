public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationDomainStandAlone: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.OrganizationDomainStandAlone.Object
        public var id: String
        public var organizationId: String
        public var domain: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var state: WorkOS.OrganizationDomainStandAlone.State?
        public var verificationPrefix: String?
        public var verificationToken: String?
        public var verificationStrategy: WorkOS.OrganizationDomainStandAlone.VerificationStrategy?

        public init(
            id: String,
            organizationId: String,
            domain: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: WorkOS.OrganizationDomainStandAlone.State? = nil,
            verificationPrefix: String? = nil,
            verificationToken: String? = nil,
            verificationStrategy: WorkOS.OrganizationDomainStandAlone.VerificationStrategy? = nil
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
            object: WorkOS.OrganizationDomainStandAlone.Object,
            id: String,
            organizationId: String,
            domain: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: WorkOS.OrganizationDomainStandAlone.State?,
            verificationPrefix: String?,
            verificationToken: String?,
            verificationStrategy: WorkOS.OrganizationDomainStandAlone.VerificationStrategy?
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

extension WorkOS.OrganizationDomainStandAlone.Object {
    public var description: String { rawValue }
}

extension WorkOS.OrganizationDomainStandAlone.State {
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

extension WorkOS.OrganizationDomainStandAlone.VerificationStrategy {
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

extension WorkOS.OrganizationDomainStandAlone {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationDomain = "organization_domain"
    }
}

extension WorkOS.OrganizationDomainStandAlone {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failed
        case legacyVerified
        case pending
        case unverified
        case verified
        case other(String)
    }
}

extension WorkOS.OrganizationDomainStandAlone {
    public enum VerificationStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dns
        case manual
        case other(String)
    }
}
