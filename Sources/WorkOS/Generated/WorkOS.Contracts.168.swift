public import WorkOS_Contracts_3
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.UserManagement.User {
    public struct AuthFactors: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.UserManagement.User {
    public var authFactors: WorkOS.Path.UserManagement.User.AuthFactors { .init(contract: contract, id: id) }
}

extension WorkOS.Path.UserManagement.User.AuthFactors {
    public func list(
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts3.UserManagement.Users.AuthFactors.Request.ListQuery.Order? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.UserAuthenticationFactorList {
        try await self.contract.userManagement.users.authFactors.list(
            id: self.id,
            WorkOSContracts3.UserManagement.Users.AuthFactors.Request.ListQuery(before: before, after: after, limit: limit, order: order)
        )
    }

    public func create(totpIssuer: String? = nil, totpUser: String? = nil, totpSecret: String? = nil) async throws(WorkOS.Failure) -> WorkOS.UserAuthenticationFactorEnrollResponse {
        try await self.contract.userManagement.users.authFactors.create(
            id: self.id,
            WorkOSContracts3.UserManagement.Users.AuthFactors.Request.Create(totpIssuer: totpIssuer, totpUser: totpUser, totpSecret: totpSecret)
        )
    }
}
