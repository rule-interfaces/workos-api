public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    public enum FlagTarget: Hashable, Sendable, JSON.Coded {
        indirect case ruleId(WorkOS.FlagTarget.RuleId)
        indirect case valueType(WorkOS.FlagTarget.ValueType)
        case other(JSON)
    }
}

extension WorkOS.FlagTarget.RuleId.Object {
    public var description: String { rawValue }
}

extension WorkOS.FlagTarget.RuleId {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flagTarget = "flag_target"
    }
}

extension WorkOS.FlagTarget.ValueType.Object {
    public var description: String { rawValue }
}

extension WorkOS.FlagTarget.ValueType.ValueTypeValue {
    public var description: String { rawValue }
}

extension WorkOS.FlagTarget.ValueType {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flagTarget = "flag_target"
    }
}

extension WorkOS.FlagTarget.ValueType {
    public enum ValueTypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case boolean
    }
}

extension WorkOS.FlagTarget {
    public static var coder: WorkOS.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["object"] == .string("flag_target") && json["value_type"] == .string("boolean") { return .valueType(try WorkOS.FlagTarget.ValueType.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("flag_target") { return .ruleId(try WorkOS.FlagTarget.RuleId.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .ruleId(let value): try WorkOS.FlagTarget.RuleId.coder.json(value)
                case .valueType(let value): try WorkOS.FlagTarget.ValueType.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension WorkOS.FlagTarget {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RuleId: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.FlagTarget.RuleId.Object
        public var id: String
        public var flagId: String
        public var flagSlug: String
        public var environmentId: String
        public var targetType: String
        public var targetId: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var ruleId: String

        public init(
            id: String,
            flagId: String,
            flagSlug: String,
            environmentId: String,
            targetType: String,
            targetId: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            ruleId: String
        ) {
            self.id = id
            self.flagId = flagId
            self.flagSlug = flagSlug
            self.environmentId = environmentId
            self.targetType = targetType
            self.targetId = targetId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.ruleId = ruleId
            self.object = .flagTarget
        }

        private init(
            object: WorkOS.FlagTarget.RuleId.Object,
            id: String,
            flagId: String,
            flagSlug: String,
            environmentId: String,
            targetType: String,
            targetId: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            ruleId: String
        ) {
            self.object = object
            self.id = id
            self.flagId = flagId
            self.flagSlug = flagSlug
            self.environmentId = environmentId
            self.targetType = targetType
            self.targetId = targetId
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.ruleId = ruleId
        }
    }
}

extension WorkOS.FlagTarget {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ValueType: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.FlagTarget.ValueType.Object
        public var id: String
        public var flagId: String
        public var flagSlug: String
        public var environmentId: String
        public var targetType: String
        public var targetId: String
        public let valueType: WorkOS.FlagTarget.ValueType.ValueTypeValue
        public var value: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            id: String,
            flagId: String,
            flagSlug: String,
            environmentId: String,
            targetType: String,
            targetId: String,
            value: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.id = id
            self.flagId = flagId
            self.flagSlug = flagSlug
            self.environmentId = environmentId
            self.targetType = targetType
            self.targetId = targetId
            self.value = value
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.object = .flagTarget
            self.valueType = .boolean
        }

        private init(
            object: WorkOS.FlagTarget.ValueType.Object,
            id: String,
            flagId: String,
            flagSlug: String,
            environmentId: String,
            targetType: String,
            targetId: String,
            valueType: WorkOS.FlagTarget.ValueType.ValueTypeValue,
            value: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.object = object
            self.id = id
            self.flagId = flagId
            self.flagSlug = flagSlug
            self.environmentId = environmentId
            self.targetType = targetType
            self.targetId = targetId
            self.valueType = valueType
            self.value = value
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}
