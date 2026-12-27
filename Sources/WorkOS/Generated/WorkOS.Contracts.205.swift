public import WorkOS_Contracts_2
public import WorkOS_Types

extension WorkOS.Path.Directory {
    public struct Users: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.Directory {
    public var users: WorkOS.Path.Directory.Users { .init(contract: contract, id: id) }
}

extension WorkOS.Path.Directory.Users {
    public func list(
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts2.Directories.Users.Request.ListQuery.Order? = nil,
        group: String? = nil,
        idpId: String? = nil,
        email: String? = nil
    ) async throws(WorkOS.Failure) -> WorkOSContracts2.Directories.Users.Reply.List {
        try await self.contract.directories.users.list(
            id: self.id,
            WorkOSContracts2.Directories.Users.Request.ListQuery(before: before, after: after, limit: limit, order: order, group: group, idpId: idpId, email: email)
        )
    }
}
