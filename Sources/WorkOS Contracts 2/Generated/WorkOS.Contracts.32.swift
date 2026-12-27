public import HTTP
public import HTTP_Router_Interface
public import Interface

extension WorkOSContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Platform: Platform.Interface, Sendable {
        public protocol Interface {
            var teams: WorkOSContracts2.Platform.Teams { get }
        }
    }
}

extension WorkOSContracts2.Platform: HTTP.Interface {}
