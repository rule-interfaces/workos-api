import WorkOS_Contracts_3
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.UserManagement {
    public struct JwtTemplate: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.UserManagement {
    public var jwtTemplate: WorkOS.Path.UserManagement.JwtTemplate { .init(contract: contract) }
}

extension WorkOS.Path.UserManagement.JwtTemplate {
    public func get() async throws(WorkOS.Failure) -> WorkOS.JwtTemplate { try await self.contract.userManagement.jwtTemplate.get() }

    public func update(content: String) async throws(WorkOS.Failure) -> WorkOS.JwtTemplate {
        try await self.contract.userManagement.jwtTemplate.update(WorkOSContracts3.UserManagement.JwtTemplate.Request.Update(content: content))
    }
}
