public import WorkOS_Contracts_3
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.UserManagement {
    public struct CorsOrigins: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.UserManagement {
    public var corsOrigins: WorkOS.Path.UserManagement.CorsOrigins { .init(contract: contract) }
}

extension WorkOS.Path.UserManagement.CorsOrigins {
    public func list(
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts3.UserManagement.CorsOrigins.Request.ListQuery.Order? = nil
    ) async throws(WorkOS.Failure) -> WorkOSContracts3.UserManagement.CorsOrigins.Reply.List {
        try await self.contract.userManagement.corsOrigins.list(WorkOSContracts3.UserManagement.CorsOrigins.Request.ListQuery(before: before, after: after, limit: limit, order: order))
    }

    public func create(origin: String) async throws(WorkOS.Failure) -> WorkOS.CorsOriginResponse {
        try await self.contract.userManagement.corsOrigins.create(WorkOSContracts3.UserManagement.CorsOrigins.Request.Create(origin: origin))
    }
}
