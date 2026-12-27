public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentToken: Hashable, Sendable, JSON.Coded {
        public var accessToken: String
        public let tokenType: WorkOS.AgentToken.TokenType
        public var expiresIn: Int64
        public var refreshToken: String
        public var agentInstanceId: String
        public var newInstance: Bool
        public var agentInstanceSessionId: String
        public var permissions: [String]

        public init(accessToken: String, expiresIn: Int64, refreshToken: String, agentInstanceId: String, newInstance: Bool, agentInstanceSessionId: String, permissions: [String]) {
            self.accessToken = accessToken
            self.expiresIn = expiresIn
            self.refreshToken = refreshToken
            self.agentInstanceId = agentInstanceId
            self.newInstance = newInstance
            self.agentInstanceSessionId = agentInstanceSessionId
            self.permissions = permissions
            self.tokenType = .bearer
        }

        private init(
            accessToken: String,
            tokenType: WorkOS.AgentToken.TokenType,
            expiresIn: Int64,
            refreshToken: String,
            agentInstanceId: String,
            newInstance: Bool,
            agentInstanceSessionId: String,
            permissions: [String]
        ) {
            self.accessToken = accessToken
            self.tokenType = tokenType
            self.expiresIn = expiresIn
            self.refreshToken = refreshToken
            self.agentInstanceId = agentInstanceId
            self.newInstance = newInstance
            self.agentInstanceSessionId = agentInstanceSessionId
            self.permissions = permissions
        }
    }
}

extension WorkOS.AgentToken.TokenType {
    public var description: String { rawValue }
}

extension WorkOS.AgentToken {
    public enum TokenType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case bearer = "Bearer"
    }
}
