public import WorkOS_Contracts_2
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Organization {
    public struct Groups: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.Organization {
    public var groups: WorkOS.Path.Organization.Groups { .init(contract: contract, id: id) }
}

extension WorkOS.Path.Organization.Groups {
    public func list(
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts2.Organizations.Groups.Request.ListQuery.Order? = nil,
        search: String? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.GroupList {
        try await self.contract.organizations.groups.list(
            id: self.id,
            WorkOSContracts2.Organizations.Groups.Request.ListQuery(before: before, after: after, limit: limit, order: order, search: search)
        )
    }

    public func create(name: String, description: String? = nil) async throws(WorkOS.Failure) -> WorkOS.Group {
        try await self.contract.organizations.groups.create(id: self.id, WorkOSContracts2.Organizations.Groups.Request.Create(name: name, description: description))
    }
}
