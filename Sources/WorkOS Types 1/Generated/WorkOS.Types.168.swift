public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlagRule: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.FlagRule.Object
        public var id: String
        public var flagId: String
        public var flagSlug: String
        public var environmentId: String
        public var position: Int64
        public let valueType: WorkOS.FlagRule.ValueType
        public var value: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var targetType: String?

        public init(
            id: String,
            flagId: String,
            flagSlug: String,
            environmentId: String,
            position: Int64,
            value: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            targetType: String? = nil
        ) {
            self.id = id
            self.flagId = flagId
            self.flagSlug = flagSlug
            self.environmentId = environmentId
            self.position = position
            self.value = value
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.targetType = targetType
            self.object = .flagRule
            self.valueType = .boolean
        }

        private init(
            object: WorkOS.FlagRule.Object,
            id: String,
            flagId: String,
            flagSlug: String,
            environmentId: String,
            position: Int64,
            valueType: WorkOS.FlagRule.ValueType,
            value: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            targetType: String?
        ) {
            self.object = object
            self.id = id
            self.flagId = flagId
            self.flagSlug = flagSlug
            self.environmentId = environmentId
            self.position = position
            self.valueType = valueType
            self.value = value
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.targetType = targetType
        }
    }
}

extension WorkOS.FlagRule.Object {
    public var description: String { rawValue }
}

extension WorkOS.FlagRule.ValueType {
    public var description: String { rawValue }
}

extension WorkOS.FlagRule {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flagRule = "flag_rule"
    }
}

extension WorkOS.FlagRule {
    public enum ValueType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case boolean
    }
}
