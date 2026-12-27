public import HTTP
public import HTTP_Router_Interface
import IETF_RFC_9110
public import Interface
public import WorkOS_Types

extension WorkOSContracts2.ProtectedResources {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct AgentBlueprints: AgentBlueprints.Interface, Sendable {
        public protocol Interface {
            func replace(id: String, agentBlueprintId: String) async throws(WorkOS.Failure)
            func delete(id: String, agentBlueprintId: String) async throws(WorkOS.Failure)
        }
    }
}

extension WorkOSContracts2.ProtectedResources.AgentBlueprints: HTTP.Interface {}

extension WorkOSContracts2.ProtectedResources.AgentBlueprints.Replace: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "protected_resources"
        \.id
        "agent_blueprints"
        \.agentBlueprintId
    }
}

extension WorkOSContracts2.ProtectedResources.AgentBlueprints.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "protected_resources"
        \.id
        "agent_blueprints"
        \.agentBlueprintId
    }
}
