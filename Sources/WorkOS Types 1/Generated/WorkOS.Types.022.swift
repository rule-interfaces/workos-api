public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserConsentOption: Hashable, Sendable, JSON.Coded {
        public var claim: String
        public let type: WorkOS.UserConsentOption.TypeValue
        public var label: String
        public var choices: [WorkOS.UserConsentOption.Choices]

        public init(claim: String, label: String, choices: [WorkOS.UserConsentOption.Choices]) {
            self.claim = claim
            self.label = label
            self.choices = choices
            self.type = .`enum`
        }

        private init(claim: String, type: WorkOS.UserConsentOption.TypeValue, label: String, choices: [WorkOS.UserConsentOption.Choices]) {
            self.claim = claim
            self.type = type
            self.label = label
            self.choices = choices
        }
    }
}

extension WorkOS.UserConsentOption.TypeValue {
    public var description: String { rawValue }
}

extension WorkOS.UserConsentOption {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `enum`
    }
}

extension WorkOS.UserConsentOption {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Choices: Hashable, Sendable, JSON.Coded {
        public var value: String?
        public var label: String?

        public init(value: String? = nil, label: String? = nil) {
            self.value = value
            self.label = label
        }
    }
}
