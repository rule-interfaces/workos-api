public import WorkOS_Contracts_2
public import WorkOS_Types_1

extension WorkOS.Path {
    public struct DirectoryUsers: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path {
    public var directoryUsers: WorkOS.Path.DirectoryUsers { .init(contract: contract) }
}

extension WorkOS.Path.DirectoryUsers {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts2.DirectoryUsers.Request.ListQuery.Order? = nil,
        directory: String? = nil,
        group: String? = nil,
        idpId: String? = nil,
        email: String? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.DirectoryUserList {
        try await self.contract.directoryUsers.list(
            WorkOSContracts2.DirectoryUsers.Request.ListQuery(before: before, after: after, limit: limit, order: order, directory: directory, group: group, idpId: idpId, email: email)
        )
    }
}
