public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import WorkOS_Types

extension WorkOSContracts2.Radar {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Detections: Detections.Interface, Sendable {
        public protocol Interface {
            func get(id: String) async throws(WorkOS.Failure) -> WorkOS.RadarDetection
        }
    }
}

extension WorkOSContracts2.Radar.Detections: HTTP.Interface {}

extension WorkOSContracts2.Radar.Detections.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "radar/detections"
        \.id
    }
}
