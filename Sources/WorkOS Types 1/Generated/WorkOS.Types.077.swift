public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Organization: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Organization.Object
        public var id: String
        public var name: String
        public var domains: [WorkOS.Organization.Domains]
        public var metadata: [String: String]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var externalId: String?
        public var stripeCustomerId: String?
        public var allowProfilesOutsideOrganization: Bool?

        public init(
            id: String,
            name: String,
            domains: [WorkOS.Organization.Domains],
            metadata: [String: String],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            externalId: String? = nil,
            stripeCustomerId: String? = nil,
            allowProfilesOutsideOrganization: Bool? = nil
        ) {
            self.id = id
            self.name = name
            self.domains = domains
            self.metadata = metadata
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.externalId = externalId
            self.stripeCustomerId = stripeCustomerId
            self.allowProfilesOutsideOrganization = allowProfilesOutsideOrganization
            self.object = .organization
        }

        private init(
            object: WorkOS.Organization.Object,
            id: String,
            name: String,
            domains: [WorkOS.Organization.Domains],
            metadata: [String: String],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            externalId: String?,
            stripeCustomerId: String?,
            allowProfilesOutsideOrganization: Bool?
        ) {
            self.object = object
            self.id = id
            self.name = name
            self.domains = domains
            self.metadata = metadata
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.externalId = externalId
            self.stripeCustomerId = stripeCustomerId
            self.allowProfilesOutsideOrganization = allowProfilesOutsideOrganization
        }
    }
}

extension WorkOS.Organization.Object {
    public var description: String { rawValue }
}

extension WorkOS.Organization.Domains.Object {
    public var description: String { rawValue }
}

extension WorkOS.Organization.Domains.State {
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

extension WorkOS.Organization.Domains.VerificationStrategy {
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

extension WorkOS.Organization.Domains {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationDomain = "organization_domain"
    }
}

extension WorkOS.Organization.Domains {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failed
        case legacyVerified
        case pending
        case unverified
        case verified
        case other(String)
    }
}

extension WorkOS.Organization.Domains {
    public enum VerificationStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dns
        case manual
        case other(String)
    }
}

extension WorkOS.Organization {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organization
    }
}

extension WorkOS.Organization {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Domains: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Organization.Domains.Object
        public var id: String
        public var organizationId: String
        public var domain: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var state: WorkOS.Organization.Domains.State?
        public var verificationPrefix: String?
        public var verificationToken: String?
        public var verificationStrategy: WorkOS.Organization.Domains.VerificationStrategy?

        public init(
            id: String,
            organizationId: String,
            domain: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: WorkOS.Organization.Domains.State? = nil,
            verificationPrefix: String? = nil,
            verificationToken: String? = nil,
            verificationStrategy: WorkOS.Organization.Domains.VerificationStrategy? = nil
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
            object: WorkOS.Organization.Domains.Object,
            id: String,
            organizationId: String,
            domain: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: WorkOS.Organization.Domains.State?,
            verificationPrefix: String?,
            verificationToken: String?,
            verificationStrategy: WorkOS.Organization.Domains.VerificationStrategy?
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
