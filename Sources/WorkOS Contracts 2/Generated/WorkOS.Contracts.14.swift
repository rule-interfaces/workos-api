public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import WorkOS_Types

extension WorkOSContracts2.FeatureFlags {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Targets: Targets.Interface, Sendable {
        public protocol Interface {
            func update(slug: String, resourceId: String) async throws(WorkOS.Failure)
            func delete(slug: String, resourceId: String) async throws(WorkOS.Failure)
        }
    }
}

extension WorkOSContracts2.FeatureFlags.Targets: HTTP.Interface {}

extension WorkOSContracts2.FeatureFlags.Targets.Update: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "feature-flags"
        \.slug
        "targets"
        \.resourceId
    }
}

extension WorkOSContracts2.FeatureFlags.Targets.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "feature-flags"
        \.slug
        "targets"
        \.resourceId
    }
}
