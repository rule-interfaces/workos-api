public import Coder
public import Email
public import WorkOS_Contracts_3
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.UserManagement {
    public struct Users: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.UserManagement {
    public var users: WorkOS.Path.UserManagement.Users { .init(contract: contract) }
}

extension WorkOS.Path.UserManagement.Users {
    public func list(
        before: String? = nil,
        after: String? = nil,
        limit: Int64? = nil,
        order: WorkOSContracts3.UserManagement.Users.Request.ListQuery.Order? = nil,
        organization: String? = nil,
        organizationId: String? = nil,
        email: String? = nil
    ) async throws(WorkOS.Failure) -> WorkOS.UserList {
        try await self.contract.userManagement.users.list(
            WorkOSContracts3.UserManagement.Users.Request.ListQuery(before: before, after: after, limit: limit, order: order, organization: organization, organizationId: organizationId, email: email)
        )
    }

    public func create(
        email: Coder::Coder.Text<Email::Email.Address>,
        firstName: String? = nil,
        lastName: String? = nil,
        name: String? = nil,
        emailVerified: Bool? = nil,
        metadata: [String: String]? = nil,
        externalId: String? = nil,
        ipAddress: String? = nil,
        userAgent: String? = nil,
        signalsId: String? = nil,
        password: String? = nil,
        passwordHash: String? = nil,
        passwordHashType: WorkOSContracts3.UserManagement.Users.Request.Create.PasswordHashType? = nil,
        passwordSaltPosition: WorkOSContracts3.UserManagement.Users.Request.Create.PasswordSaltPosition? = nil
    ) async throws(WorkOS.Failure) -> WorkOSContracts3.UserManagement.Users.Reply.Create {
        try await self.contract.userManagement.users.create(
            WorkOSContracts3.UserManagement.Users.Request.Create(
                email: email,
                firstName: firstName,
                lastName: lastName,
                name: name,
                emailVerified: emailVerified,
                metadata: metadata,
                externalId: externalId,
                ipAddress: ipAddress,
                userAgent: userAgent,
                signalsId: signalsId,
                password: password,
                passwordHash: passwordHash,
                passwordHashType: passwordHashType,
                passwordSaltPosition: passwordSaltPosition
            )
        )
    }
}
