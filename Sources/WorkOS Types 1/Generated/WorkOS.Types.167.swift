import Coder_Macros
public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventContext: Hashable, Sendable, JSON.Coded {
        public var googleAnalyticsClientId: String?
        public var googleAnalyticsSessions: [WorkOS.EventContext.GoogleAnalyticsSessions]?
        public var ajsAnonymousId: String?
        public var clientId: String?
        public var actor: WorkOS.EventContextActor?
        public var previousAttributes: JSON?

        public init(
            googleAnalyticsClientId: String? = nil,
            googleAnalyticsSessions: [WorkOS.EventContext.GoogleAnalyticsSessions]? = nil,
            ajsAnonymousId: String? = nil,
            clientId: String? = nil,
            actor: WorkOS.EventContextActor? = nil,
            previousAttributes: JSON? = nil
        ) {
            self.googleAnalyticsClientId = googleAnalyticsClientId
            self.googleAnalyticsSessions = googleAnalyticsSessions
            self.ajsAnonymousId = ajsAnonymousId
            self.clientId = clientId
            self.actor = actor
            self.previousAttributes = previousAttributes
        }
    }
}

extension WorkOS.EventContext {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GoogleAnalyticsSessions: Hashable, Sendable, JSON.Coded {
        @Named("containerId")
        public var containerId: String
        @Named("sessionId")
        public var sessionId: String?
        @Named("sessionNumber")
        public var sessionNumber: String?

        public init(containerId: String, sessionId: String? = nil, sessionNumber: String? = nil) {
            self.containerId = containerId
            self.sessionId = sessionId
            self.sessionNumber = sessionNumber
        }
    }
}
