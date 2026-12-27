public import Coder
public import Email
public import WorkOS_Contracts_3
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.UserManagement {
    public struct User: Sendable {
        package let contract: WorkOSContracts.API
        package let id: String
    }
}

extension WorkOS.Path.UserManagement {
    public func user(_ id: String) -> WorkOS.Path.UserManagement.User { .init(contract: contract, id: id) }
}

extension WorkOS.Path.UserManagement.User {
    public func get() async throws(WorkOS.Failure) -> WorkOS.User { try await self.contract.userManagement.users.get(id: self.id) }

    public func update(
        email: Coder::Coder.Text<Email::Email.Address>? = nil,
        firstName: String? = nil,
        lastName: String? = nil,
        name: String? = nil,
        emailVerified: Bool? = nil,
        metadata: [String: String]? = nil,
        externalId: String? = nil,
        locale: String? = nil,
        password: String? = nil,
        passwordHash: String? = nil,
        passwordHashType: WorkOSContracts3.UserManagement.Users.Request.Update.PasswordHashType? = nil,
        passwordSaltPosition: WorkOSContracts3.UserManagement.Users.Request.Update.PasswordSaltPosition? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.User {
        try await self.contract.userManagement.users.update(
            id: self.id,
            WorkOSContracts3.UserManagement.Users.Request.Update(
                email: email,
                firstName: firstName,
                lastName: lastName,
                name: name,
                emailVerified: emailVerified,
                metadata: metadata,
                externalId: externalId,
                locale: locale,
                password: password,
                passwordHash: passwordHash,
                passwordHashType: passwordHashType,
                passwordSaltPosition: passwordSaltPosition
            )
        )
    }

    public func delete() async throws(WorkOS.Failure) { try await self.contract.userManagement.users.delete(id: self.id) }
}
