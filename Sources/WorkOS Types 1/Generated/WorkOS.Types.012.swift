public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuditLogSchemaActor: Hashable, Sendable, JSON.Coded {
        public var metadata: JSON

        public init(metadata: JSON) {
            self.metadata = metadata
        }
    }
}

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuditLogSchemaTarget: Hashable, Sendable, JSON.Coded {
        public var type: String
        public var metadata: JSON?

        public init(type: String, metadata: JSON? = nil) {
            self.type = type
            self.metadata = metadata
        }
    }
}
