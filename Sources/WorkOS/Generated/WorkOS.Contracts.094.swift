import WorkOS_Contracts_2
public import WorkOS_Types

extension WorkOS.Path.Portal {
    public struct RevokeLink: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.Portal {
    public var revokeLink: WorkOS.Path.Portal.RevokeLink { .init(contract: contract) }
}

extension WorkOS.Path.Portal.RevokeLink {
    public func create(organization: String, externalUserId: String) async throws(WorkOS.Failure) {
        try await self.contract.portal.revokeLink.create(WorkOSContracts2.Portal.RevokeLink.Request.Create(organization: organization, externalUserId: externalUserId))
    }
}
