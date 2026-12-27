public import HTTP
public import HTTP_Router_Interface
public import Interface

extension WorkOSContracts1.Agents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Claims: Claims.Interface, Sendable {
        public protocol Interface {
            var attempts: WorkOSContracts1.Agents.Claims.Attempts { get }
        }
    }
}

extension WorkOSContracts1.Agents.Claims: HTTP.Interface {}
