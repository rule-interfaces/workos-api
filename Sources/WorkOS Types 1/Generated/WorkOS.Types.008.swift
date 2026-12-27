public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentInstanceSession: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.AgentInstanceSession.Object
        public var id: String
        public var agentInstanceId: String
        public var status: WorkOS.AgentInstanceSession.Status
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var revokedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            agentInstanceId: String,
            status: WorkOS.AgentInstanceSession.Status,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            revokedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.agentInstanceId = agentInstanceId
            self.status = status
            self.expiresAt = expiresAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.revokedAt = revokedAt
            self.object = .agentInstanceSession
        }

        private init(
            object: WorkOS.AgentInstanceSession.Object,
            id: String,
            agentInstanceId: String,
            status: WorkOS.AgentInstanceSession.Status,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            revokedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.object = object
            self.id = id
            self.agentInstanceId = agentInstanceId
            self.status = status
            self.expiresAt = expiresAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.revokedAt = revokedAt
        }
    }
}

extension WorkOS.AgentInstanceSession.Object {
    public var description: String { rawValue }
}

extension WorkOS.AgentInstanceSession.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "revoked": .revoked
            case "expired": .expired
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .revoked: "revoked"
        case .expired: "expired"
        case .other(let value): value
        }
    }
}

extension WorkOS.AgentInstanceSession {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentInstanceSession = "agent_instance_session"
    }
}

extension WorkOS.AgentInstanceSession {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case revoked
        case expired
        case other(String)
    }
}
