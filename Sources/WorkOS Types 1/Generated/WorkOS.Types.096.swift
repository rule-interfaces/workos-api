public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Team: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Team.Object
        public var id: String
        public var name: String
        public var productionState: WorkOS.Team.ProductionState
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var productionEnabledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            name: String,
            productionState: WorkOS.Team.ProductionState,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            productionEnabledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.name = name
            self.productionState = productionState
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.productionEnabledAt = productionEnabledAt
            self.object = .team
        }

        private init(
            object: WorkOS.Team.Object,
            id: String,
            name: String,
            productionState: WorkOS.Team.ProductionState,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            productionEnabledAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.object = object
            self.id = id
            self.name = name
            self.productionState = productionState
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.productionEnabledAt = productionEnabledAt
        }
    }
}

extension WorkOS.Team.Object {
    public var description: String { rawValue }
}

extension WorkOS.Team.ProductionState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Active": .active
            case "Inactive": .inactive
            case "Suspended": .suspended
            case "Deleting": .deleting
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "Active"
        case .inactive: "Inactive"
        case .suspended: "Suspended"
        case .deleting: "Deleting"
        case .other(let value): value
        }
    }
}

extension WorkOS.Team {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case team
    }
}

extension WorkOS.Team {
    public enum ProductionState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case suspended
        case deleting
        case other(String)
    }
}
