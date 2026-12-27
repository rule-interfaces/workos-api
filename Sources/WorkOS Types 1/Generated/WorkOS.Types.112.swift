public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserInvite: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.UserInvite.Object
        public var id: String
        public var email: String
        public var state: WorkOS.UserInvite.State
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var token: String
        public var acceptInvitationUrl: String
        public var acceptedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var revokedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var organizationId: String?
        public var inviterUserId: String?
        public var acceptedUserId: String?
        public var roleSlug: String?

        public init(
            id: String,
            email: String,
            state: WorkOS.UserInvite.State,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            token: String,
            acceptInvitationUrl: String,
            acceptedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            revokedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            organizationId: String? = nil,
            inviterUserId: String? = nil,
            acceptedUserId: String? = nil,
            roleSlug: String? = nil
        ) {
            self.id = id
            self.email = email
            self.state = state
            self.expiresAt = expiresAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.token = token
            self.acceptInvitationUrl = acceptInvitationUrl
            self.acceptedAt = acceptedAt
            self.revokedAt = revokedAt
            self.organizationId = organizationId
            self.inviterUserId = inviterUserId
            self.acceptedUserId = acceptedUserId
            self.roleSlug = roleSlug
            self.object = .invitation
        }

        private init(
            object: WorkOS.UserInvite.Object,
            id: String,
            email: String,
            state: WorkOS.UserInvite.State,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            token: String,
            acceptInvitationUrl: String,
            acceptedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            revokedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            organizationId: String?,
            inviterUserId: String?,
            acceptedUserId: String?,
            roleSlug: String?
        ) {
            self.object = object
            self.id = id
            self.email = email
            self.state = state
            self.expiresAt = expiresAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.token = token
            self.acceptInvitationUrl = acceptInvitationUrl
            self.acceptedAt = acceptedAt
            self.revokedAt = revokedAt
            self.organizationId = organizationId
            self.inviterUserId = inviterUserId
            self.acceptedUserId = acceptedUserId
            self.roleSlug = roleSlug
        }
    }
}

extension WorkOS.UserInvite.Object {
    public var description: String { rawValue }
}

extension WorkOS.UserInvite.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "accepted": .accepted
            case "expired": .expired
            case "revoked": .revoked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .accepted: "accepted"
        case .expired: "expired"
        case .revoked: "revoked"
        case .other(let value): value
        }
    }
}

extension WorkOS.UserInvite {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case invitation
    }
}

extension WorkOS.UserInvite {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case accepted
        case expired
        case revoked
        case other(String)
    }
}
