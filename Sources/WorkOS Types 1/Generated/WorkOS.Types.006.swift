public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentInstance: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.AgentInstance.Object
        public var id: String
        public var agentBlueprintId: String
        public var organizationId: String
        public var type: WorkOS.AgentInstance.TypeValue
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var organizationMembershipId: String?

        public init(
            id: String,
            agentBlueprintId: String,
            organizationId: String,
            type: WorkOS.AgentInstance.TypeValue,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            organizationMembershipId: String? = nil
        ) {
            self.id = id
            self.agentBlueprintId = agentBlueprintId
            self.organizationId = organizationId
            self.type = type
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.organizationMembershipId = organizationMembershipId
            self.object = .agentInstance
        }

        private init(
            object: WorkOS.AgentInstance.Object,
            id: String,
            agentBlueprintId: String,
            organizationId: String,
            type: WorkOS.AgentInstance.TypeValue,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            organizationMembershipId: String?
        ) {
            self.object = object
            self.id = id
            self.agentBlueprintId = agentBlueprintId
            self.organizationId = organizationId
            self.type = type
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.organizationMembershipId = organizationMembershipId
        }
    }
}

extension WorkOS.AgentInstance.Object {
    public var description: String { rawValue }
}

extension WorkOS.AgentInstance.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "delegated": .delegated
            case "autonomous": .autonomous
            case "anonymous": .anonymous
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .delegated: "delegated"
        case .autonomous: "autonomous"
        case .anonymous: "anonymous"
        case .other(let value): value
        }
    }
}

extension WorkOS.AgentInstance {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentInstance = "agent_instance"
    }
}

extension WorkOS.AgentInstance {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case delegated
        case autonomous
        case anonymous
        case other(String)
    }
}
