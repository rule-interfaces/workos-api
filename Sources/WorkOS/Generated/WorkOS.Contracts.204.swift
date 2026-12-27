public import WorkOS_Contracts_2
public import WorkOS_Types

extension WorkOS.Path.Directory {
    public struct Groups: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.Directory {
    public var groups: WorkOS.Path.Directory.Groups { .init(contract: contract, id: id) }
}

extension WorkOS.Path.Directory.Groups {
    public func list(
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts2.Directories.Groups.Request.ListQuery.Order? = nil,
        user: String? = nil
    ) async throws(WorkOS.Failure) -> WorkOSContracts2.Directories.Groups.Reply.List {
        try await self.contract.directories.groups.list(id: self.id, WorkOSContracts2.Directories.Groups.Request.ListQuery(before: before, after: after, limit: limit, order: order, user: user))
    }
}
