public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuditLogEventTarget: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var type: String
        public var name: String?
        public var metadata: [String: WorkOS.AuditLogEventTarget.Metadata]?

        public init(id: String, type: String, name: String? = nil, metadata: [String: WorkOS.AuditLogEventTarget.Metadata]? = nil) {
            self.id = id
            self.type = type
            self.name = name
            self.metadata = metadata
        }
    }
}

extension WorkOS.AuditLogEventTarget.Metadata {
    public static var coder: WorkOS.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString { return .text(try String.coder.parse(json: json)) }
                if json.isNumber { return .number(try Double.coder.parse(json: json)) }
                if json.isBool { return .flag(try Bool.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .number(let value): try Double.coder.json(value)
                case .flag(let value): try Bool.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension WorkOS.AuditLogEventTarget {
    public enum Metadata: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case number(Double)
        indirect case flag(Bool)
        case other(JSON)
    }
}
