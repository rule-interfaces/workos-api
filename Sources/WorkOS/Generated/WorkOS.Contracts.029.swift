public import WorkOS_Contracts_1
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Auth.Factors {
    public struct Enroll: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.Auth.Factors {
    public var enroll: WorkOS.Path.Auth.Factors.Enroll { .init(contract: contract) }
}

extension WorkOS.Path.Auth.Factors.Enroll {
    public func create(
        type: WorkOSContracts1.Auth.Factors.Enroll.Request.Create.TypeValue,
        phoneNumber: String? = nil,
        totpIssuer: String? = nil,
        totpUser: String? = nil,
        userId: String? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.AuthenticationFactorEnrolled {
        try await self.contract.auth.factors.enroll.create(
            WorkOSContracts1.Auth.Factors.Enroll.Request.Create(type: type, phoneNumber: phoneNumber, totpIssuer: totpIssuer, totpUser: totpUser, userId: userId)
        )
    }
}
