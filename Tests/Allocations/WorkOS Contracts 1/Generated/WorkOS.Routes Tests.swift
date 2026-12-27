#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import WorkOS_Contracts_1

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("WorkOSContracts1.Agents.Blueprints.Tokens.Validate.Create.route", expected: 3) { Benchmark.consume(WorkOSContracts1.Agents.Blueprints.Tokens.Validate.Create.route) }
            Self.record("WorkOSContracts1.Agents.Blueprints.Tokens.Run.route", expected: 3) { Benchmark.consume(WorkOSContracts1.Agents.Blueprints.Tokens.Run.route) }
            Self.record("WorkOSContracts1.Agents.Blueprints.List.route", expected: 2) { Benchmark.consume(WorkOSContracts1.Agents.Blueprints.List.route) }
            Self.record("WorkOSContracts1.Agents.Blueprints.Create.route", expected: 2) { Benchmark.consume(WorkOSContracts1.Agents.Blueprints.Create.route) }
            Self.record("WorkOSContracts1.Agents.Blueprints.Get.route", expected: 2) { Benchmark.consume(WorkOSContracts1.Agents.Blueprints.Get.route) }
            Self.record("WorkOSContracts1.Agents.Blueprints.Update.route", expected: 2) { Benchmark.consume(WorkOSContracts1.Agents.Blueprints.Update.route) }
            Self.record("WorkOSContracts1.Agents.Blueprints.Delete.route", expected: 2) { Benchmark.consume(WorkOSContracts1.Agents.Blueprints.Delete.route) }
            Self.record("WorkOSContracts1.Agents.Claims.Attempts.Update.route", expected: 2) { Benchmark.consume(WorkOSContracts1.Agents.Claims.Attempts.Update.route) }
            Self.record("WorkOSContracts1.Agents.Credentials.Validate.Create.route", expected: 2) { Benchmark.consume(WorkOSContracts1.Agents.Credentials.Validate.Create.route) }
            Self.record("WorkOSContracts1.Agents.Instances.List.route", expected: 2) { Benchmark.consume(WorkOSContracts1.Agents.Instances.List.route) }
            Self.record("WorkOSContracts1.Agents.Instances.Get.route", expected: 2) { Benchmark.consume(WorkOSContracts1.Agents.Instances.Get.route) }
            Self.record("WorkOSContracts1.Agents.Instances.Delete.route", expected: 2) { Benchmark.consume(WorkOSContracts1.Agents.Instances.Delete.route) }
            Self.record("WorkOSContracts1.Agents.Registrations.List.route", expected: 2) { Benchmark.consume(WorkOSContracts1.Agents.Registrations.List.route) }
            Self.record("WorkOSContracts1.Agents.Registrations.Get.route", expected: 2) { Benchmark.consume(WorkOSContracts1.Agents.Registrations.Get.route) }
            Self.record("WorkOSContracts1.Agents.Registrations.Revoke.route", expected: 3) { Benchmark.consume(WorkOSContracts1.Agents.Registrations.Revoke.route) }
            Self.record("WorkOSContracts1.Agents.Sessions.List.route", expected: 2) { Benchmark.consume(WorkOSContracts1.Agents.Sessions.List.route) }
            Self.record("WorkOSContracts1.Agents.Sessions.Get.route", expected: 2) { Benchmark.consume(WorkOSContracts1.Agents.Sessions.Get.route) }
            Self.record("WorkOSContracts1.Agents.Sessions.Revoke.route", expected: 3) { Benchmark.consume(WorkOSContracts1.Agents.Sessions.Revoke.route) }
            Self.record("WorkOSContracts1.ApiKeys.Validations.Create.route", expected: 2) { Benchmark.consume(WorkOSContracts1.ApiKeys.Validations.Create.route) }
            Self.record("WorkOSContracts1.ApiKeys.Delete.route", expected: 2) { Benchmark.consume(WorkOSContracts1.ApiKeys.Delete.route) }
            Self.record("WorkOSContracts1.ApiKeys.Expire.route", expected: 3) { Benchmark.consume(WorkOSContracts1.ApiKeys.Expire.route) }
            Self.record("WorkOSContracts1.AuditLogs.Actions.Schemas.List.route", expected: 3) { Benchmark.consume(WorkOSContracts1.AuditLogs.Actions.Schemas.List.route) }
            Self.record("WorkOSContracts1.AuditLogs.Actions.Schemas.Create.route", expected: 3) { Benchmark.consume(WorkOSContracts1.AuditLogs.Actions.Schemas.Create.route) }
            Self.record("WorkOSContracts1.AuditLogs.Actions.List.route", expected: 2) { Benchmark.consume(WorkOSContracts1.AuditLogs.Actions.List.route) }
            Self.record("WorkOSContracts1.AuditLogs.Events.Create.route", expected: 2) { Benchmark.consume(WorkOSContracts1.AuditLogs.Events.Create.route) }
            Self.record("WorkOSContracts1.AuditLogs.Exports.Create.route", expected: 2) { Benchmark.consume(WorkOSContracts1.AuditLogs.Exports.Create.route) }
            Self.record("WorkOSContracts1.AuditLogs.Exports.Get.route", expected: 2) { Benchmark.consume(WorkOSContracts1.AuditLogs.Exports.Get.route) }
            Self.record("WorkOSContracts1.Auth.Challenges.Verify.route", expected: 3) { Benchmark.consume(WorkOSContracts1.Auth.Challenges.Verify.route) }
            Self.record("WorkOSContracts1.Auth.Factors.Enroll.Create.route", expected: 2) { Benchmark.consume(WorkOSContracts1.Auth.Factors.Enroll.Create.route) }
            Self.record("WorkOSContracts1.Auth.Factors.Get.route", expected: 2) { Benchmark.consume(WorkOSContracts1.Auth.Factors.Get.route) }
            Self.record("WorkOSContracts1.Auth.Factors.Delete.route", expected: 2) { Benchmark.consume(WorkOSContracts1.Auth.Factors.Delete.route) }
            Self.record("WorkOSContracts1.Auth.Factors.Challenge.route", expected: 3) { Benchmark.consume(WorkOSContracts1.Auth.Factors.Challenge.route) }
            Self.record("WorkOSContracts1.Authkit.Oauth2.Complete.Create.route", expected: 2) { Benchmark.consume(WorkOSContracts1.Authkit.Oauth2.Complete.Create.route) }
            Self.record("WorkOSContracts1.Authorization.Groups.RoleAssignments.List.route", expected: 3) { Benchmark.consume(WorkOSContracts1.Authorization.Groups.RoleAssignments.List.route) }
            Self.record("WorkOSContracts1.Authorization.Groups.RoleAssignments.Create.route", expected: 3) { Benchmark.consume(WorkOSContracts1.Authorization.Groups.RoleAssignments.Create.route) }
            Self.record("WorkOSContracts1.Authorization.Groups.RoleAssignments.Replace.route", expected: 3) { Benchmark.consume(WorkOSContracts1.Authorization.Groups.RoleAssignments.Replace.route) }
            Self.record("WorkOSContracts1.Authorization.Groups.RoleAssignments.Update.route", expected: 3) { Benchmark.consume(WorkOSContracts1.Authorization.Groups.RoleAssignments.Update.route) }
            Self.record("WorkOSContracts1.Authorization.Groups.RoleAssignments.DeleteGroupIdRequest.route", expected: 3) {
                Benchmark.consume(WorkOSContracts1.Authorization.Groups.RoleAssignments.DeleteGroupIdRequest.route)
            }
            Self.record("WorkOSContracts1.Authorization.Groups.RoleAssignments.Get.route", expected: 3) { Benchmark.consume(WorkOSContracts1.Authorization.Groups.RoleAssignments.Get.route) }
            Self.record("WorkOSContracts1.Authorization.Groups.RoleAssignments.DeleteGroupIdRoleAssignmentId.route", expected: 3) {
                Benchmark.consume(WorkOSContracts1.Authorization.Groups.RoleAssignments.DeleteGroupIdRoleAssignmentId.route)
            }
            Self.record("WorkOSContracts1.Authorization.OrganizationMemberships.Resources.Permissions.ListOrganizationMembershipIdResourceId.route", expected: 5) {
                Benchmark.consume(WorkOSContracts1.Authorization.OrganizationMemberships.Resources.Permissions.ListOrganizationMembershipIdResourceId.route)
            }
            Self.record("WorkOSContracts1.Authorization.OrganizationMemberships.Resources.Permissions.ListOrganizationMembershipIdResourceTypeSlug.route", expected: 5) {
                Benchmark.consume(WorkOSContracts1.Authorization.OrganizationMemberships.Resources.Permissions.ListOrganizationMembershipIdResourceTypeSlug.route)
            }
            Self.record("WorkOSContracts1.Authorization.OrganizationMemberships.Resources.List.route", expected: 4) {
                Benchmark.consume(WorkOSContracts1.Authorization.OrganizationMemberships.Resources.List.route)
            }
            Self.record("WorkOSContracts1.Authorization.OrganizationMemberships.RoleAssignments.List.route", expected: 4) {
                Benchmark.consume(WorkOSContracts1.Authorization.OrganizationMemberships.RoleAssignments.List.route)
            }
            Self.record("WorkOSContracts1.Authorization.OrganizationMemberships.RoleAssignments.Create.route", expected: 4) {
                Benchmark.consume(WorkOSContracts1.Authorization.OrganizationMemberships.RoleAssignments.Create.route)
            }
            Self.record("WorkOSContracts1.Authorization.OrganizationMemberships.RoleAssignments.Update.route", expected: 4) {
                Benchmark.consume(WorkOSContracts1.Authorization.OrganizationMemberships.RoleAssignments.Update.route)
            }
            Self.record("WorkOSContracts1.Authorization.OrganizationMemberships.RoleAssignments.DeleteOrganizationMembershipIdRequest.route", expected: 4) {
                Benchmark.consume(WorkOSContracts1.Authorization.OrganizationMemberships.RoleAssignments.DeleteOrganizationMembershipIdRequest.route)
            }
            Self.record("WorkOSContracts1.Authorization.OrganizationMemberships.RoleAssignments.DeleteOrganizationMembershipIdRoleAssignmentId.route", expected: 4) {
                Benchmark.consume(WorkOSContracts1.Authorization.OrganizationMemberships.RoleAssignments.DeleteOrganizationMembershipIdRoleAssignmentId.route)
            }
            Self.record("WorkOSContracts1.Authorization.OrganizationMemberships.Check.route", expected: 4) { Benchmark.consume(WorkOSContracts1.Authorization.OrganizationMemberships.Check.route) }
            Self.record("WorkOSContracts1.Authorization.Organizations.DefaultRole.Get.route", expected: 3) { Benchmark.consume(WorkOSContracts1.Authorization.Organizations.DefaultRole.Get.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("WorkOSContracts1.Authorization.Organizations.DefaultRole.Replace.route", expected: 3) {
                Benchmark.consume(WorkOSContracts1.Authorization.Organizations.DefaultRole.Replace.route)
            }
            Self.record("WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Create.route", expected: 4) {
                Benchmark.consume(WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Create.route)
            }
            Self.record("WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Replace.route", expected: 4) {
                Benchmark.consume(WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Replace.route)
            }
            Self.record("WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Delete.route", expected: 4) {
                Benchmark.consume(WorkOSContracts1.Authorization.Organizations.Roles.Permissions.Delete.route)
            }
            Self.record("WorkOSContracts1.Authorization.Organizations.Roles.List.route", expected: 3) { Benchmark.consume(WorkOSContracts1.Authorization.Organizations.Roles.List.route) }
            Self.record("WorkOSContracts1.Authorization.Organizations.Roles.Create.route", expected: 3) { Benchmark.consume(WorkOSContracts1.Authorization.Organizations.Roles.Create.route) }
            Self.record("WorkOSContracts1.Authorization.Organizations.Roles.Get.route", expected: 3) { Benchmark.consume(WorkOSContracts1.Authorization.Organizations.Roles.Get.route) }
            Self.record("WorkOSContracts1.Authorization.Organizations.Roles.Update.route", expected: 3) { Benchmark.consume(WorkOSContracts1.Authorization.Organizations.Roles.Update.route) }
            Self.record("WorkOSContracts1.Authorization.Organizations.Roles.Delete.route", expected: 3) { Benchmark.consume(WorkOSContracts1.Authorization.Organizations.Roles.Delete.route) }
            Self.record("WorkOSContracts1.Authorization.Organizations.Resources.OrganizationMemberships.List.route", expected: 4) {
                Benchmark.consume(WorkOSContracts1.Authorization.Organizations.Resources.OrganizationMemberships.List.route)
            }
            Self.record("WorkOSContracts1.Authorization.Organizations.Resources.RoleAssignments.List.route", expected: 4) {
                Benchmark.consume(WorkOSContracts1.Authorization.Organizations.Resources.RoleAssignments.List.route)
            }
            Self.record("WorkOSContracts1.Authorization.Organizations.Resources.Get.route", expected: 3) { Benchmark.consume(WorkOSContracts1.Authorization.Organizations.Resources.Get.route) }
            Self.record("WorkOSContracts1.Authorization.Organizations.Resources.Update.route", expected: 3) { Benchmark.consume(WorkOSContracts1.Authorization.Organizations.Resources.Update.route) }
            Self.record("WorkOSContracts1.Authorization.Organizations.Resources.Delete.route", expected: 3) { Benchmark.consume(WorkOSContracts1.Authorization.Organizations.Resources.Delete.route) }
            Self.record("WorkOSContracts1.Authorization.Permissions.List.route", expected: 2) { Benchmark.consume(WorkOSContracts1.Authorization.Permissions.List.route) }
            Self.record("WorkOSContracts1.Authorization.Permissions.Create.route", expected: 2) { Benchmark.consume(WorkOSContracts1.Authorization.Permissions.Create.route) }
            Self.record("WorkOSContracts1.Authorization.Permissions.Get.route", expected: 2) { Benchmark.consume(WorkOSContracts1.Authorization.Permissions.Get.route) }
            Self.record("WorkOSContracts1.Authorization.Permissions.Update.route", expected: 2) { Benchmark.consume(WorkOSContracts1.Authorization.Permissions.Update.route) }
            Self.record("WorkOSContracts1.Authorization.Permissions.Delete.route", expected: 2) { Benchmark.consume(WorkOSContracts1.Authorization.Permissions.Delete.route) }
            Self.record("WorkOSContracts1.Authorization.Resources.OrganizationMemberships.List.route", expected: 3) {
                Benchmark.consume(WorkOSContracts1.Authorization.Resources.OrganizationMemberships.List.route)
            }
            Self.record("WorkOSContracts1.Authorization.Resources.RoleAssignments.List.route", expected: 3) { Benchmark.consume(WorkOSContracts1.Authorization.Resources.RoleAssignments.List.route) }
            Self.record("WorkOSContracts1.Authorization.Resources.List.route", expected: 2) { Benchmark.consume(WorkOSContracts1.Authorization.Resources.List.route) }
            Self.record("WorkOSContracts1.Authorization.Resources.Create.route", expected: 2) { Benchmark.consume(WorkOSContracts1.Authorization.Resources.Create.route) }
            Self.record("WorkOSContracts1.Authorization.Resources.Get.route", expected: 2) { Benchmark.consume(WorkOSContracts1.Authorization.Resources.Get.route) }
            Self.record("WorkOSContracts1.Authorization.Resources.Update.route", expected: 2) { Benchmark.consume(WorkOSContracts1.Authorization.Resources.Update.route) }
            Self.record("WorkOSContracts1.Authorization.Resources.Delete.route", expected: 2) { Benchmark.consume(WorkOSContracts1.Authorization.Resources.Delete.route) }
            Self.record("WorkOSContracts1.Authorization.Roles.Permissions.Create.route", expected: 3) { Benchmark.consume(WorkOSContracts1.Authorization.Roles.Permissions.Create.route) }
            Self.record("WorkOSContracts1.Authorization.Roles.Permissions.Replace.route", expected: 3) { Benchmark.consume(WorkOSContracts1.Authorization.Roles.Permissions.Replace.route) }
            Self.record("WorkOSContracts1.Authorization.Roles.List.route", expected: 2) { Benchmark.consume(WorkOSContracts1.Authorization.Roles.List.route) }
            Self.record("WorkOSContracts1.Authorization.Roles.Create.route", expected: 2) { Benchmark.consume(WorkOSContracts1.Authorization.Roles.Create.route) }
            Self.record("WorkOSContracts1.Authorization.Roles.Get.route", expected: 2) { Benchmark.consume(WorkOSContracts1.Authorization.Roles.Get.route) }
            Self.record("WorkOSContracts1.Authorization.Roles.Update.route", expected: 2) { Benchmark.consume(WorkOSContracts1.Authorization.Roles.Update.route) }
            Self.record("WorkOSContracts1.Client.Token.Create.route", expected: 2) { Benchmark.consume(WorkOSContracts1.Client.Token.Create.route) }
            Self.record("WorkOSContracts1.Connect.Applications.ClientSecrets.List.route", expected: 3) { Benchmark.consume(WorkOSContracts1.Connect.Applications.ClientSecrets.List.route) }
            Self.record("WorkOSContracts1.Connect.Applications.ClientSecrets.Create.route", expected: 3) { Benchmark.consume(WorkOSContracts1.Connect.Applications.ClientSecrets.Create.route) }
            Self.record("WorkOSContracts1.Connect.Applications.List.route", expected: 2) { Benchmark.consume(WorkOSContracts1.Connect.Applications.List.route) }
            Self.record("WorkOSContracts1.Connect.Applications.Create.route", expected: 2) { Benchmark.consume(WorkOSContracts1.Connect.Applications.Create.route) }
            Self.record("WorkOSContracts1.Connect.Applications.Get.route", expected: 2) { Benchmark.consume(WorkOSContracts1.Connect.Applications.Get.route) }
            Self.record("WorkOSContracts1.Connect.Applications.Update.route", expected: 2) { Benchmark.consume(WorkOSContracts1.Connect.Applications.Update.route) }
            Self.record("WorkOSContracts1.Connect.Applications.Delete.route", expected: 2) { Benchmark.consume(WorkOSContracts1.Connect.Applications.Delete.route) }
            Self.record("WorkOSContracts1.Connect.ClientSecrets.Delete.route", expected: 2) { Benchmark.consume(WorkOSContracts1.Connect.ClientSecrets.Delete.route) }
            Self.record("WorkOSContracts1.Connections.SamlIdpSigningCerts.List.route", expected: 3) { Benchmark.consume(WorkOSContracts1.Connections.SamlIdpSigningCerts.List.route) }
            Self.record("WorkOSContracts1.Connections.SamlIdpSigningCerts.Create.route", expected: 3) { Benchmark.consume(WorkOSContracts1.Connections.SamlIdpSigningCerts.Create.route) }
            Self.record("WorkOSContracts1.Connections.SamlIdpSigningCerts.Delete.route", expected: 3) { Benchmark.consume(WorkOSContracts1.Connections.SamlIdpSigningCerts.Delete.route) }
            Self.record("WorkOSContracts1.Connections.SamlSpEncryptionCerts.List.route", expected: 3) { Benchmark.consume(WorkOSContracts1.Connections.SamlSpEncryptionCerts.List.route) }
            Self.record("WorkOSContracts1.Connections.SamlSpEncryptionCerts.Create.route", expected: 3) { Benchmark.consume(WorkOSContracts1.Connections.SamlSpEncryptionCerts.Create.route) }
            Self.record("WorkOSContracts1.Connections.SamlSpEncryptionCerts.Delete.route", expected: 3) { Benchmark.consume(WorkOSContracts1.Connections.SamlSpEncryptionCerts.Delete.route) }
            Self.record("WorkOSContracts1.Connections.SamlSpSigningCert.Get.route", expected: 3) { Benchmark.consume(WorkOSContracts1.Connections.SamlSpSigningCert.Get.route) }
            Self.record("WorkOSContracts1.Connections.SamlSpSigningCert.Create.route", expected: 3) { Benchmark.consume(WorkOSContracts1.Connections.SamlSpSigningCert.Create.route) }
            Self.record("WorkOSContracts1.Connections.SamlSpSigningCert.Delete.route", expected: 3) { Benchmark.consume(WorkOSContracts1.Connections.SamlSpSigningCert.Delete.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("WorkOSContracts1.Connections.List.route", expected: 2) { Benchmark.consume(WorkOSContracts1.Connections.List.route) }
            Self.record("WorkOSContracts1.Connections.Create.route", expected: 2) { Benchmark.consume(WorkOSContracts1.Connections.Create.route) }
            Self.record("WorkOSContracts1.Connections.Get.route", expected: 2) { Benchmark.consume(WorkOSContracts1.Connections.Get.route) }
            Self.record("WorkOSContracts1.Connections.Update.route", expected: 2) { Benchmark.consume(WorkOSContracts1.Connections.Update.route) }
            Self.record("WorkOSContracts1.Connections.Delete.route", expected: 2) { Benchmark.consume(WorkOSContracts1.Connections.Delete.route) }
        }
    }
#endif
