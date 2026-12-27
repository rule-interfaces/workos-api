public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts3.UserManagement {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RadarChallenges: RadarChallenges.Interface, Sendable {
        public protocol Interface {
            func create(_ request: WorkOSContracts3.UserManagement.RadarChallenges.Request.Create) async throws(WorkOS.Failure) -> WorkOS.SendRadarSmsChallengeResponse
            func get(id: String) async throws(WorkOS.Failure) -> WorkOS.RadarChallenge
        }
    }
}

extension WorkOSContracts3.UserManagement.RadarChallenges: HTTP.Interface {}

extension WorkOSContracts3.UserManagement.RadarChallenges.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "user_management/radar_challenges"
        HTTP.Body.json(WorkOSContracts3.UserManagement.RadarChallenges.Request.Create.self)
    }
}

extension WorkOSContracts3.UserManagement.RadarChallenges.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "user_management/radar_challenges"
        \.id
    }
}

extension WorkOSContracts3.UserManagement.RadarChallenges {
    public enum Request {}
}

extension WorkOSContracts3.UserManagement.RadarChallenges.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var userId: String
        public var pendingAuthenticationToken: String
        public var phoneNumber: String
        public var ipAddress: String?
        public var userAgent: String?

        public init(userId: String, pendingAuthenticationToken: String, phoneNumber: String, ipAddress: String? = nil, userAgent: String? = nil) {
            self.userId = userId
            self.pendingAuthenticationToken = pendingAuthenticationToken
            self.phoneNumber = phoneNumber
            self.ipAddress = ipAddress
            self.userAgent = userAgent
        }
    }
}
