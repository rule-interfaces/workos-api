public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarDetectionPreviousAttempt: Hashable, Sendable, JSON.Coded {
        public var attemptId: String
        public var location: WorkOS.RadarDetectionPreviousAttempt.Location
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var ipAddress: String?
        public var userAgent: String?

        public init(
            attemptId: String,
            location: WorkOS.RadarDetectionPreviousAttempt.Location,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            ipAddress: String? = nil,
            userAgent: String? = nil
        ) {
            self.attemptId = attemptId
            self.location = location
            self.createdAt = createdAt
            self.ipAddress = ipAddress
            self.userAgent = userAgent
        }
    }
}

extension WorkOS.RadarDetectionPreviousAttempt {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Location: Hashable, Sendable, JSON.Coded {
        public var city: String?
        public var country: String?

        public init(city: String? = nil, country: String? = nil) {
            self.city = city
            self.country = country
        }
    }
}
