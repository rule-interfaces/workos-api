public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventContextActor: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var source: WorkOS.EventContextActor.Source
        public var name: String?

        public init(id: String, source: WorkOS.EventContextActor.Source, name: String? = nil) {
            self.id = id
            self.source = source
            self.name = name
        }
    }
}

extension WorkOS.EventContextActor.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api": .api
            case "dashboard": .dashboard
            case "admin_portal": .adminPortal
            case "system": .system
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .api: "api"
        case .dashboard: "dashboard"
        case .adminPortal: "admin_portal"
        case .system: "system"
        case .other(let value): value
        }
    }
}

extension WorkOS.EventContextActor {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case dashboard
        case adminPortal
        case system
        case other(String)
    }
}
