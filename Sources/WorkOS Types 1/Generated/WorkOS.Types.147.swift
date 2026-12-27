public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WebhookEndpoint: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.WebhookEndpoint.Object
        public var id: String
        public var endpointUrl: String
        public var status: WorkOS.WebhookEndpoint.Status
        public var events: [String]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var secret: String?

        public init(
            id: String,
            endpointUrl: String,
            status: WorkOS.WebhookEndpoint.Status,
            events: [String],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            secret: String? = nil
        ) {
            self.id = id
            self.endpointUrl = endpointUrl
            self.status = status
            self.events = events
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.secret = secret
            self.object = .webhookEndpoint
        }

        private init(
            object: WorkOS.WebhookEndpoint.Object,
            id: String,
            endpointUrl: String,
            status: WorkOS.WebhookEndpoint.Status,
            events: [String],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            secret: String?
        ) {
            self.object = object
            self.id = id
            self.endpointUrl = endpointUrl
            self.status = status
            self.events = events
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.secret = secret
        }
    }
}

extension WorkOS.WebhookEndpoint.Object {
    public var description: String { rawValue }
}

extension WorkOS.WebhookEndpoint.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension WorkOS.WebhookEndpoint {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case webhookEndpoint = "webhook_endpoint"
    }
}

extension WorkOS.WebhookEndpoint {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}
