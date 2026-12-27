public import WorkOS_Contracts_1
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Connect {
    public struct Applications: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.Connect {
    public var applications: WorkOS.Path.Connect.Applications { .init(contract: contract) }
}

extension WorkOS.Path.Connect.Applications {
    public func list(
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts1.Connect.Applications.Request.ListQuery.Order? = nil,
        registrationTypes: WorkOS.Joined<WorkOSContracts1.Connect.Applications.Request.ListQuery.RegistrationTypes>? = nil,
        organizationId: String? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.ConnectApplicationList {
        try await self.contract.connect.applications.list(
            WorkOSContracts1.Connect.Applications.Request.ListQuery(before: before, after: after, limit: limit, order: order, registrationTypes: registrationTypes, organizationId: organizationId)
        )
    }

    public func create(_ request: WorkOSContracts1.Connect.Applications.Request.CreateBody) async throws(WorkOS.Failure) -> WorkOS.ConnectApplication {
        try await self.contract.connect.applications.create(request)
    }
}
