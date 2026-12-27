public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultKey: Hashable, Sendable, JSON.Coded {
        public var context: [String: String]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var id: String
        public var provider: WorkOS.VaultKey.Provider
        public var ready: Bool
        public var state: String
        public var description: String?
        public var keyRotation: WorkOS.VaultKeyRotation?
        public var rotations: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]?
        public var scheduledDeletion: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var type: String?

        public init(
            context: [String: String],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            id: String,
            provider: WorkOS.VaultKey.Provider,
            ready: Bool,
            state: String,
            description: String? = nil,
            keyRotation: WorkOS.VaultKeyRotation? = nil,
            rotations: [Coder::Coder.Text<IETF.RFC.`3339`.DateTime>]? = nil,
            scheduledDeletion: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            type: String? = nil
        ) {
            self.context = context
            self.createdAt = createdAt
            self.id = id
            self.provider = provider
            self.ready = ready
            self.state = state
            self.description = description
            self.keyRotation = keyRotation
            self.rotations = rotations
            self.scheduledDeletion = scheduledDeletion
            self.type = type
        }
    }
}

extension WorkOS.VaultKey.Provider {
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

extension WorkOS.VaultKey {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case wosVault
        case awsKms
        case other(String)
    }
}
