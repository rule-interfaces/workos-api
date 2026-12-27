public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultKeySummary: Hashable, Sendable, JSON.Coded {
        public var context: [String: String]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var provider: WorkOS.VaultKeySummary.Provider

        public init(context: [String: String], createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, id: String, provider: WorkOS.VaultKeySummary.Provider) {
            self.context = context
            self.createdAt = createdAt
            self.id = id
            self.provider = provider
        }
    }
}

extension WorkOS.VaultKeySummary.Provider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "wos_vault": .wosVault
            case "aws_kms": .awsKms
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .wosVault: "wos_vault"
        case .awsKms: "aws_kms"
        case .other(let value): value
        }
    }
}

extension WorkOS.VaultKeySummary {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case wosVault
        case awsKms
        case other(String)
    }
}
