public import HTTP
public import HTTP_Router_Interface
public import Interface

extension WorkOSContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Portal: Portal.Interface, Sendable {
        public protocol Interface {
            var generateLink: WorkOSContracts2.Portal.GenerateLink { get }
            var revokeLink: WorkOSContracts2.Portal.RevokeLink { get }
        }
    }
}

extension WorkOSContracts2.Portal: HTTP.Interface {}
