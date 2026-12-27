public import HTTP
public import HTTP_Router_Interface
public import Interface

extension WorkOSContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Agents: Agents.Interface, Sendable {
        public protocol Interface {
            var blueprints: WorkOSContracts1.Agents.Blueprints { get }
            var claims: WorkOSContracts1.Agents.Claims { get }
            var credentials: WorkOSContracts1.Agents.Credentials { get }
            var instances: WorkOSContracts1.Agents.Instances { get }
            var registrations: WorkOSContracts1.Agents.Registrations { get }
            var sessions: WorkOSContracts1.Agents.Sessions { get }
        }
    }
}

extension WorkOSContracts1.Agents: HTTP.Interface {}
