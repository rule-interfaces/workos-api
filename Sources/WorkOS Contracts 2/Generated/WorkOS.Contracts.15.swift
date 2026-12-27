public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct FeatureFlags: FeatureFlags.Interface, Sendable {
        public protocol Interface {
            var disable: WorkOSContracts2.FeatureFlags.Disable { get }
            var enable: WorkOSContracts2.FeatureFlags.Enable { get }
            var targets: WorkOSContracts2.FeatureFlags.Targets { get }
            func list(_ query: WorkOSContracts2.FeatureFlags.Request.ListQuery) async throws(WorkOS.Failure) -> WorkOS.FlagList
            func get(slug: String) async throws(WorkOS.Failure) -> WorkOS.Flag
        }
    }
}

extension WorkOSContracts2.FeatureFlags: HTTP.Interface {}

extension WorkOSContracts2.FeatureFlags.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "feature-flags"
        HTTP.Query.form(WorkOSContracts2.FeatureFlags.Request.ListQuery.self)
    }
}

extension WorkOSContracts2.FeatureFlags.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "feature-flags"
        \.slug
    }
}

extension WorkOSContracts2.FeatureFlags {
    public enum Request {}
}

extension WorkOSContracts2.FeatureFlags.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var before: String?
        public var after: String?
        public var limit: Int64?
        public var order: WorkOSContracts2.FeatureFlags.Request.ListQuery.Order?

        public init(before: String? = nil, after: String? = nil, limit: Int64? = nil, order: WorkOSContracts2.FeatureFlags.Request.ListQuery.Order? = nil) {
            self.before = before
            self.after = after
            self.limit = limit
            self.order = order
        }
    }
}

extension WorkOSContracts2.FeatureFlags.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension WorkOSContracts2.FeatureFlags.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case normal
        case desc
        case asc
    }
}
