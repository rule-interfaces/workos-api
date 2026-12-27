public import HTTP
public import HTTP_Router_Interface
public import Interface

extension WorkOSContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Auth: Auth.Interface, Sendable {
        public protocol Interface {
            var challenges: WorkOSContracts1.Auth.Challenges { get }
            var factors: WorkOSContracts1.Auth.Factors { get }
        }
    }
}

extension WorkOSContracts1.Auth: HTTP.Interface {}
