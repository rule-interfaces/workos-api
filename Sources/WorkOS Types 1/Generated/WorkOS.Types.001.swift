public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentTokenValidation: Hashable, Sendable, JSON.Coded {
        public let valid: WorkOS.AgentTokenValidation.Valid
        public var agentInstanceId: String
        public var agentInstanceSessionId: String
        public var organizationId: String
        public var permissions: [String]
        public var sessionExpiresAt: String
        public var applicationGrantId: String?
        public var intent: String?
        public var actingUserId: String?

        public init(
            agentInstanceId: String,
            agentInstanceSessionId: String,
            organizationId: String,
            permissions: [String],
            sessionExpiresAt: String,
            applicationGrantId: String? = nil,
            intent: String? = nil,
            actingUserId: String? = nil
        ) {
            self.agentInstanceId = agentInstanceId
            self.agentInstanceSessionId = agentInstanceSessionId
            self.organizationId = organizationId
            self.permissions = permissions
            self.sessionExpiresAt = sessionExpiresAt
            self.applicationGrantId = applicationGrantId
            self.intent = intent
            self.actingUserId = actingUserId
            self.valid = .`true`
        }

        private init(
            valid: WorkOS.AgentTokenValidation.Valid,
            agentInstanceId: String,
            agentInstanceSessionId: String,
            organizationId: String,
            permissions: [String],
            sessionExpiresAt: String,
            applicationGrantId: String?,
            intent: String?,
            actingUserId: String?
        ) {
            self.valid = valid
            self.agentInstanceId = agentInstanceId
            self.agentInstanceSessionId = agentInstanceSessionId
            self.organizationId = organizationId
            self.permissions = permissions
            self.sessionExpiresAt = sessionExpiresAt
            self.applicationGrantId = applicationGrantId
            self.intent = intent
            self.actingUserId = actingUserId
        }
    }
}

extension WorkOS.AgentTokenValidation.Valid {
    public static var coder: WorkOS.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                guard json == .bool(true) else { throw .typeMismatch(expected: "true", got: "another value") }
                return .`true`
            },
            write: { (_: Self) throws(JSON.Error) in .bool(true) }
        )
    }
}

extension WorkOS.AgentTokenValidation {
    public enum Valid: Hashable, Sendable, JSON.Coded {
        case `true`
    }
}
