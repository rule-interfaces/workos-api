public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarDetectionImpossibleTravelDetails: Hashable, Sendable, JSON.Coded {
        public var previous: WorkOS.RadarDetectionPreviousAttempt
        public var distanceKm: Double
        public var speedKmPerS: Double

        public init(previous: WorkOS.RadarDetectionPreviousAttempt, distanceKm: Double, speedKmPerS: Double) {
            self.previous = previous
            self.distanceKm = distanceKm
            self.speedKmPerS = speedKmPerS
        }
    }
}
