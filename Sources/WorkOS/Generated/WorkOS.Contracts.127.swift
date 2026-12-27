import WorkOS_Contracts_3
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.UserManagement {
    public struct RadarChallenges: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.UserManagement {
    public var radarChallenges: WorkOS.Path.UserManagement.RadarChallenges { .init(contract: contract) }
}

extension WorkOS.Path.UserManagement.RadarChallenges {
    public func create(
        userId: String,
        pendingAuthenticationToken: String,
        phoneNumber: String,
        ipAddress: String? = nil,
        userAgent: String? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.SendRadarSmsChallengeResponse {
        try await self.contract.userManagement.radarChallenges.create(
            WorkOSContracts3.UserManagement.RadarChallenges.Request.Create(
                userId: userId,
                pendingAuthenticationToken: pendingAuthenticationToken,
                phoneNumber: phoneNumber,
                ipAddress: ipAddress,
                userAgent: userAgent
            )
        )
    }
}
