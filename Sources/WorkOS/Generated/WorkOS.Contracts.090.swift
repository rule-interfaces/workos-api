public import Coder
public import Email
import WorkOS_Contracts_2
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.Platform {
    public struct Teams: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.Platform {
    public var teams: WorkOS.Path.Platform.Teams { .init(contract: contract) }
}

extension WorkOS.Path.Platform.Teams {
    public func create(adminEmail: Coder::Coder.Text<Email::Email.Address>, name: String) async throws(WorkOS.Failure) -> WorkOS.Team {
        try await self.contract.platform.teams.create(WorkOSContracts2.Platform.Teams.Request.Create(adminEmail: adminEmail, name: name))
    }
}
