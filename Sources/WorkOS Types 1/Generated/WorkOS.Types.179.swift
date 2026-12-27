public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarDetectionUnrecognizedDeviceDetails: Hashable, Sendable, JSON.Coded {
        public var previousDevice: WorkOS.RadarDetectionPreviousAttempt?

        public init(previousDevice: WorkOS.RadarDetectionPreviousAttempt? = nil) {
            self.previousDevice = previousDevice
        }
    }
}
