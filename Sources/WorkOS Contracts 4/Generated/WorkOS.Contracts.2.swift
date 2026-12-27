public import HTTP
public import HTTP_Router_Interface
public import Interface

extension WorkOSContracts4 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Widgets: Widgets.Interface, Sendable {
        public protocol Interface {
            var token: WorkOSContracts4.Widgets.Token { get }
        }
    }
}

extension WorkOSContracts4.Widgets: HTTP.Interface {}
