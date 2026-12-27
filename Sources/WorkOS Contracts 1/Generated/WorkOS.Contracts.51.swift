public import HTTP
public import HTTP_Router_Interface
public import Interface

extension WorkOSContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Connect: Connect.Interface, Sendable {
        public protocol Interface {
            var applications: WorkOSContracts1.Connect.Applications { get }
            var clientSecrets: WorkOSContracts1.Connect.ClientSecrets { get }
        }
    }
}

extension WorkOSContracts1.Connect: HTTP.Interface {}
