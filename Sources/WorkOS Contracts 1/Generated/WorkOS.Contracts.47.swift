public import HTTP
public import HTTP_Router_Interface
public import Interface

extension WorkOSContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Client: Client.Interface, Sendable {
        public protocol Interface {
            var token: WorkOSContracts1.Client.Token { get }
        }
    }
}

extension WorkOSContracts1.Client: HTTP.Interface {}
