public import Coder
public import Email
public import WorkOS_Contracts_2
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Radar {
    public struct Attempts: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.Radar {
    public var attempts: WorkOS.Path.Radar.Attempts { .init(contract: contract) }
}

extension WorkOS.Path.Radar.Attempts {
    public func create(
        ipAddress: String,
        userAgent: String,
        email: Coder::Coder.Text<Email::Email.Address>,
        authMethod: WorkOSContracts2.Radar.Attempts.Request.Create.AuthMethod,
        action: WorkOSContracts2.Radar.Attempts.Request.Create.Action,
        signalsId: String? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.RadarStandaloneResponse {
        try await self.contract.radar.attempts.create(
            WorkOSContracts2.Radar.Attempts.Request.Create(ipAddress: ipAddress, userAgent: userAgent, email: email, authMethod: authMethod, action: action, signalsId: signalsId)
        )
    }
}
