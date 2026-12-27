public import WorkOS_Contracts_3
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.UserManagement {
    public struct Authenticate: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.UserManagement {
    public var authenticate: WorkOS.Path.UserManagement.Authenticate { .init(contract: contract) }
}

extension WorkOS.Path.UserManagement.Authenticate {
    public func create(_ request: WorkOSContracts3.UserManagement.Authenticate.Request.CreateBody) async throws(WorkOS.Failure) -> WorkOS.AuthenticateResponse {
        try await self.contract.userManagement.authenticate.create(request)
    }
}
