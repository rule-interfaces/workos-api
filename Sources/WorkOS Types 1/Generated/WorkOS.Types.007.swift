public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentRegistration: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var agentIdentity: WorkOS.AgentRegistration.AgentIdentity
        public var organizationId: String
        public var status: WorkOS.AgentRegistration.Status
        public var kind: WorkOS.AgentRegistration.Kind
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var revokedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var claim: WorkOS.AgentRegistration.Claim?

        public init(
            id: String,
            agentIdentity: WorkOS.AgentRegistration.AgentIdentity,
            organizationId: String,
            status: WorkOS.AgentRegistration.Status,
            kind: WorkOS.AgentRegistration.Kind,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            revokedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            claim: WorkOS.AgentRegistration.Claim? = nil
        ) {
            self.id = id
            self.agentIdentity = agentIdentity
            self.organizationId = organizationId
            self.status = status
            self.kind = kind
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.revokedAt = revokedAt
            self.claim = claim
        }
    }
}

extension WorkOS.AgentRegistration.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unverified": .unverified
            case "verified": .verified
            case "expired": .expired
            case "revoked": .revoked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unverified: "unverified"
        case .verified: "verified"
        case .expired: "expired"
        case .revoked: "revoked"
        case .other(let value): value
        }
    }
}

extension WorkOS.AgentRegistration.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "anonymous": .anonymous
            case "service_auth": .serviceAuth
            case "identity_assertion": .identityAssertion
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .anonymous: "anonymous"
        case .serviceAuth: "service_auth"
        case .identityAssertion: "identity_assertion"
        case .other(let value): value
        }
    }
}

extension WorkOS.AgentRegistration.Claim {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClaimCompletion: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var claimedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            id: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            claimedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.id = id
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.expiresAt = expiresAt
            self.claimedAt = claimedAt
        }
    }
}

extension WorkOS.AgentRegistration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentIdentity: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var userlandUserId: String?

        public init(id: String, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, userlandUserId: String? = nil) {
            self.id = id
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.userlandUserId = userlandUserId
        }
    }
}

extension WorkOS.AgentRegistration {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unverified
        case verified
        case expired
        case revoked
        case other(String)
    }
}

extension WorkOS.AgentRegistration {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case anonymous
        case serviceAuth
        case identityAssertion
        case other(String)
    }
}

extension WorkOS.AgentRegistration {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Claim: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var claimCompletion: WorkOS.AgentRegistration.Claim.ClaimCompletion?

        public init(
            id: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            claimCompletion: WorkOS.AgentRegistration.Claim.ClaimCompletion? = nil
        ) {
            self.id = id
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.expiresAt = expiresAt
            self.claimCompletion = claimCompletion
        }
    }
}
