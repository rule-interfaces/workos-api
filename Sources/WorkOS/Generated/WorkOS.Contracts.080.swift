public import WorkOS_Contracts_2
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path {
    public struct Directories: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path {
    public var directories: WorkOS.Path.Directories { .init(contract: contract) }
}

extension WorkOS.Path.Directories {
    public func list(
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts2.Directories.Request.ListQuery.Order? = nil,
        organizationId: String? = nil,
        search: String? = nil,
        domain: String? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.DirectoryList {
        try await self.contract.directories.list(
            WorkOSContracts2.Directories.Request.ListQuery(before: before, after: after, limit: limit, order: order, organizationId: organizationId, search: search, domain: domain)
        )
    }
}
