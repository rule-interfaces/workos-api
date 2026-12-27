public import HTTP
public import HTTP_Router_Interface
public import Interface

extension WorkOSContracts1.Agents {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Credentials: Credentials.Interface, Sendable {
        public protocol Interface {
            var validate: WorkOSContracts1.Agents.Credentials.Validate { get }
        }
    }
}

extension WorkOSContracts1.Agents.Credentials: HTTP.Interface {}
