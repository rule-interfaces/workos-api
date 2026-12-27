public import HTTP
public import HTTP_Router_Interface
public import Interface

extension WorkOSContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Radar: Radar.Interface, Sendable {
        public protocol Interface {
            var attempts: WorkOSContracts2.Radar.Attempts { get }
            var detections: WorkOSContracts2.Radar.Detections { get }
            var lists: WorkOSContracts2.Radar.Lists { get }
        }
    }
}

extension WorkOSContracts2.Radar: HTTP.Interface {}
