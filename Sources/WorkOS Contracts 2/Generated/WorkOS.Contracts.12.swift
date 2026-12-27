public import Coder
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import WorkOS_Types

extension WorkOSContracts2.FeatureFlags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Disable: Disable.Interface, Sendable {
        public protocol Interface {
            func replace(slug: String) async throws(WorkOS.Failure) -> WorkOSContracts2.FeatureFlags.Disable.Reply.Replace
        }
    }
}

extension WorkOSContracts2.FeatureFlags.Disable: HTTP.Interface {}

extension WorkOSContracts2.FeatureFlags.Disable.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "feature-flags"
        \.slug
        "disable"
    }
}

extension WorkOSContracts2.FeatureFlags.Disable {
    public enum Reply {}
}

extension WorkOSContracts2.FeatureFlags.Disable.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
        public let object: WorkOSContracts2.FeatureFlags.Disable.Reply.Replace.Object
        public var id: String
        public var slug: String
        public var name: String
        public var tags: [String]
        public var enabled: Bool
        public var defaultValue: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?
        public var owner: WorkOSContracts2.FeatureFlags.Disable.Reply.Replace.Owner?

        public init(
            id: String,
            slug: String,
            name: String,
            tags: [String],
            enabled: Bool,
            defaultValue: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil,
            owner: WorkOSContracts2.FeatureFlags.Disable.Reply.Replace.Owner? = nil
        ) {
            self.id = id
            self.slug = slug
            self.name = name
            self.tags = tags
            self.enabled = enabled
            self.defaultValue = defaultValue
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.owner = owner
            self.object = .featureFlag
        }

        private init(
            object: WorkOSContracts2.FeatureFlags.Disable.Reply.Replace.Object,
            id: String,
            slug: String,
            name: String,
            tags: [String],
            enabled: Bool,
            defaultValue: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String?,
            owner: WorkOSContracts2.FeatureFlags.Disable.Reply.Replace.Owner?
        ) {
            self.object = object
            self.id = id
            self.slug = slug
            self.name = name
            self.tags = tags
            self.enabled = enabled
            self.defaultValue = defaultValue
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.owner = owner
        }
    }
}

extension WorkOSContracts2.FeatureFlags.Disable.Reply.Replace.Object {
    public var description: String { rawValue }
}

extension WorkOSContracts2.FeatureFlags.Disable.Reply.Replace {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case featureFlag = "feature_flag"
    }
}

extension WorkOSContracts2.FeatureFlags.Disable.Reply.Replace {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Owner: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var firstName: String?
        public var lastName: String?

        public init(email: String, firstName: String? = nil, lastName: String? = nil) {
            self.email = email
            self.firstName = firstName
            self.lastName = lastName
        }
    }
}
