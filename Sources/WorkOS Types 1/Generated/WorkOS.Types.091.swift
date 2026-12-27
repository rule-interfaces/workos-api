public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuerTrust: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.IssuerTrust.Object
        public var id: String
        public var organizationId: String
        public var type: WorkOS.IssuerTrust.TypeValue
        public var issuer: String
        public var enabled: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            id: String,
            organizationId: String,
            type: WorkOS.IssuerTrust.TypeValue,
            issuer: String,
            enabled: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.id = id
            self.organizationId = organizationId
            self.type = type
            self.issuer = issuer
            self.enabled = enabled
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.object = .issuerTrust
        }

        private init(
            object: WorkOS.IssuerTrust.Object,
            id: String,
            organizationId: String,
            type: WorkOS.IssuerTrust.TypeValue,
            issuer: String,
            enabled: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.object = object
            self.id = id
            self.organizationId = organizationId
            self.type = type
            self.issuer = issuer
            self.enabled = enabled
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension WorkOS.IssuerTrust.Object {
    public var description: String { rawValue }
}

extension WorkOS.IssuerTrust.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "claude": .claude
            case "openai": .openai
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .claude: "claude"
        case .openai: "openai"
        case .other(let value): value
        }
    }
}

extension WorkOS.IssuerTrust {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case issuerTrust = "issuer_trust"
    }
}

extension WorkOS.IssuerTrust {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case claude
        case openai
        case other(String)
    }
}
