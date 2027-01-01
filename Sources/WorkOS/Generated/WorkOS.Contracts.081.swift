public import WorkOS_Contracts_2
public import WorkOS_Types_1

extension WorkOS.Path {
    public struct DirectoryGroups: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path {
    public var directoryGroups: WorkOS.Path.DirectoryGroups { .init(contract: contract) }
}

extension WorkOS.Path.DirectoryGroups {
    @available(*, deprecated, message: "The description marks this call as deprecated.")
    public func list(
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts2.DirectoryGroups.Request.ListQuery.Order? = nil,
        directory: String? = nil,
        user: String? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.DirectoryGroupList {
        try await self.contract.directoryGroups.list(WorkOSContracts2.DirectoryGroups.Request.ListQuery(before: before, after: after, limit: limit, order: order, directory: directory, user: user))
    }
}
