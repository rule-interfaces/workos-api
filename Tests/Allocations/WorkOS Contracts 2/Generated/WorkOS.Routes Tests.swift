#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import WorkOS_Contracts_2

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("WorkOSContracts2.DataIntegrations.Finish.Create.route", expected: 3) { Benchmark.consume(WorkOSContracts2.DataIntegrations.Finish.Create.route) }
            Self.record("WorkOSContracts2.DataIntegrations.ApiKey.Create.route", expected: 3) { Benchmark.consume(WorkOSContracts2.DataIntegrations.ApiKey.Create.route) }
            Self.record("WorkOSContracts2.DataIntegrations.ApiKey.Replace.route", expected: 3) { Benchmark.consume(WorkOSContracts2.DataIntegrations.ApiKey.Replace.route) }
            Self.record("WorkOSContracts2.DataIntegrations.ClientCredentials.Create.route", expected: 3) { Benchmark.consume(WorkOSContracts2.DataIntegrations.ClientCredentials.Create.route) }
            Self.record("WorkOSContracts2.DataIntegrations.ClientCredentials.Replace.route", expected: 3) { Benchmark.consume(WorkOSContracts2.DataIntegrations.ClientCredentials.Replace.route) }
            Self.record("WorkOSContracts2.DataIntegrations.Organization.Get.route", expected: 3) { Benchmark.consume(WorkOSContracts2.DataIntegrations.Organization.Get.route) }
            Self.record("WorkOSContracts2.DataIntegrations.Organization.Update.route", expected: 3) { Benchmark.consume(WorkOSContracts2.DataIntegrations.Organization.Update.route) }
            Self.record("WorkOSContracts2.DataIntegrations.Organization.Delete.route", expected: 3) { Benchmark.consume(WorkOSContracts2.DataIntegrations.Organization.Delete.route) }
            Self.record("WorkOSContracts2.DataIntegrations.List.route", expected: 2) { Benchmark.consume(WorkOSContracts2.DataIntegrations.List.route) }
            Self.record("WorkOSContracts2.DataIntegrations.Create.route", expected: 2) { Benchmark.consume(WorkOSContracts2.DataIntegrations.Create.route) }
            Self.record("WorkOSContracts2.DataIntegrations.Get.route", expected: 2) { Benchmark.consume(WorkOSContracts2.DataIntegrations.Get.route) }
            Self.record("WorkOSContracts2.DataIntegrations.Update.route", expected: 2) { Benchmark.consume(WorkOSContracts2.DataIntegrations.Update.route) }
            Self.record("WorkOSContracts2.DataIntegrations.Delete.route", expected: 2) { Benchmark.consume(WorkOSContracts2.DataIntegrations.Delete.route) }
            Self.record("WorkOSContracts2.DataIntegrations.Authorize.route", expected: 3) { Benchmark.consume(WorkOSContracts2.DataIntegrations.Authorize.route) }
            Self.record("WorkOSContracts2.DataIntegrations.Credentials.route", expected: 3) { Benchmark.consume(WorkOSContracts2.DataIntegrations.Credentials.route) }
            Self.record("WorkOSContracts2.DataIntegrations.Token.route", expected: 3) { Benchmark.consume(WorkOSContracts2.DataIntegrations.Token.route) }
            Self.record("WorkOSContracts2.Directories.Groups.List.route", expected: 3) { Benchmark.consume(WorkOSContracts2.Directories.Groups.List.route) }
            Self.record("WorkOSContracts2.Directories.Groups.Get.route", expected: 3) { Benchmark.consume(WorkOSContracts2.Directories.Groups.Get.route) }
            Self.record("WorkOSContracts2.Directories.Users.List.route", expected: 3) { Benchmark.consume(WorkOSContracts2.Directories.Users.List.route) }
            Self.record("WorkOSContracts2.Directories.Users.Get.route", expected: 3) { Benchmark.consume(WorkOSContracts2.Directories.Users.Get.route) }
            Self.record("WorkOSContracts2.Directories.List.route", expected: 2) { Benchmark.consume(WorkOSContracts2.Directories.List.route) }
            Self.record("WorkOSContracts2.Directories.Get.route", expected: 2) { Benchmark.consume(WorkOSContracts2.Directories.Get.route) }
            Self.record("WorkOSContracts2.Directories.Delete.route", expected: 2) { Benchmark.consume(WorkOSContracts2.Directories.Delete.route) }
            Self.record("WorkOSContracts2.Directories.Sync.route", expected: 3) { Benchmark.consume(WorkOSContracts2.Directories.Sync.route) }
            Self.record("WorkOSContracts2.DirectoryGroups.List.route", expected: 2) { Benchmark.consume(WorkOSContracts2.DirectoryGroups.List.route) }
            Self.record("WorkOSContracts2.DirectoryGroups.Get.route", expected: 2) { Benchmark.consume(WorkOSContracts2.DirectoryGroups.Get.route) }
            Self.record("WorkOSContracts2.DirectoryUsers.List.route", expected: 2) { Benchmark.consume(WorkOSContracts2.DirectoryUsers.List.route) }
            Self.record("WorkOSContracts2.DirectoryUsers.Get.route", expected: 2) { Benchmark.consume(WorkOSContracts2.DirectoryUsers.Get.route) }
            Self.record("WorkOSContracts2.Events.List.route", expected: 2) { Benchmark.consume(WorkOSContracts2.Events.List.route) }
            Self.record("WorkOSContracts2.FeatureFlags.Disable.Replace.route", expected: 3) { Benchmark.consume(WorkOSContracts2.FeatureFlags.Disable.Replace.route) }
            Self.record("WorkOSContracts2.FeatureFlags.Enable.Replace.route", expected: 3) { Benchmark.consume(WorkOSContracts2.FeatureFlags.Enable.Replace.route) }
            Self.record("WorkOSContracts2.FeatureFlags.Targets.Update.route", expected: 3) { Benchmark.consume(WorkOSContracts2.FeatureFlags.Targets.Update.route) }
            Self.record("WorkOSContracts2.FeatureFlags.Targets.Delete.route", expected: 3) { Benchmark.consume(WorkOSContracts2.FeatureFlags.Targets.Delete.route) }
            Self.record("WorkOSContracts2.FeatureFlags.List.route", expected: 2) { Benchmark.consume(WorkOSContracts2.FeatureFlags.List.route) }
            Self.record("WorkOSContracts2.FeatureFlags.Get.route", expected: 2) { Benchmark.consume(WorkOSContracts2.FeatureFlags.Get.route) }
            Self.record("WorkOSContracts2.OrganizationDomains.Create.route", expected: 2) { Benchmark.consume(WorkOSContracts2.OrganizationDomains.Create.route) }
            Self.record("WorkOSContracts2.OrganizationDomains.Get.route", expected: 2) { Benchmark.consume(WorkOSContracts2.OrganizationDomains.Get.route) }
            Self.record("WorkOSContracts2.OrganizationDomains.Delete.route", expected: 2) { Benchmark.consume(WorkOSContracts2.OrganizationDomains.Delete.route) }
            Self.record("WorkOSContracts2.OrganizationDomains.Verify.route", expected: 3) { Benchmark.consume(WorkOSContracts2.OrganizationDomains.Verify.route) }
            Self.record("WorkOSContracts2.Organizations.ExternalId.Get.route", expected: 2) { Benchmark.consume(WorkOSContracts2.Organizations.ExternalId.Get.route) }
            Self.record("WorkOSContracts2.Organizations.AuditLogConfiguration.Get.route", expected: 4) { Benchmark.consume(WorkOSContracts2.Organizations.AuditLogConfiguration.Get.route) }
            Self.record("WorkOSContracts2.Organizations.AuditLogsRetention.Get.route", expected: 4) { Benchmark.consume(WorkOSContracts2.Organizations.AuditLogsRetention.Get.route) }
            Self.record("WorkOSContracts2.Organizations.AuditLogsRetention.Replace.route", expected: 3) { Benchmark.consume(WorkOSContracts2.Organizations.AuditLogsRetention.Replace.route) }
            Self.record("WorkOSContracts2.Organizations.ApiKeys.List.route", expected: 4) { Benchmark.consume(WorkOSContracts2.Organizations.ApiKeys.List.route) }
            Self.record("WorkOSContracts2.Organizations.ApiKeys.Create.route", expected: 3) { Benchmark.consume(WorkOSContracts2.Organizations.ApiKeys.Create.route) }
            Self.record("WorkOSContracts2.Organizations.DataIntegrationConfigurations.List.route", expected: 4) {
                Benchmark.consume(WorkOSContracts2.Organizations.DataIntegrationConfigurations.List.route)
            }
            Self.record("WorkOSContracts2.Organizations.DataIntegrationConfigurations.Replace.route", expected: 3) {
                Benchmark.consume(WorkOSContracts2.Organizations.DataIntegrationConfigurations.Replace.route)
            }
            Self.record("WorkOSContracts2.Organizations.FeatureFlags.List.route", expected: 4) { Benchmark.consume(WorkOSContracts2.Organizations.FeatureFlags.List.route) }
            Self.record("WorkOSContracts2.Organizations.Groups.OrganizationMemberships.List.route", expected: 4) {
                Benchmark.consume(WorkOSContracts2.Organizations.Groups.OrganizationMemberships.List.route)
            }
            Self.record("WorkOSContracts2.Organizations.Groups.OrganizationMemberships.Create.route", expected: 4) {
                Benchmark.consume(WorkOSContracts2.Organizations.Groups.OrganizationMemberships.Create.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("WorkOSContracts2.Organizations.Groups.OrganizationMemberships.Update.route", expected: 4) {
                Benchmark.consume(WorkOSContracts2.Organizations.Groups.OrganizationMemberships.Update.route)
            }
            Self.record("WorkOSContracts2.Organizations.Groups.OrganizationMemberships.Delete.route", expected: 4) {
                Benchmark.consume(WorkOSContracts2.Organizations.Groups.OrganizationMemberships.Delete.route)
            }
            Self.record("WorkOSContracts2.Organizations.Groups.List.route", expected: 4) { Benchmark.consume(WorkOSContracts2.Organizations.Groups.List.route) }
            Self.record("WorkOSContracts2.Organizations.Groups.Create.route", expected: 3) { Benchmark.consume(WorkOSContracts2.Organizations.Groups.Create.route) }
            Self.record("WorkOSContracts2.Organizations.Groups.Get.route", expected: 3) { Benchmark.consume(WorkOSContracts2.Organizations.Groups.Get.route) }
            Self.record("WorkOSContracts2.Organizations.Groups.Update.route", expected: 3) { Benchmark.consume(WorkOSContracts2.Organizations.Groups.Update.route) }
            Self.record("WorkOSContracts2.Organizations.Groups.Delete.route", expected: 3) { Benchmark.consume(WorkOSContracts2.Organizations.Groups.Delete.route) }
            Self.record("WorkOSContracts2.Organizations.AuthorizedApplications.List.route", expected: 4) { Benchmark.consume(WorkOSContracts2.Organizations.AuthorizedApplications.List.route) }
            Self.record("WorkOSContracts2.Organizations.ConnectedAccounts.Get.route", expected: 3) { Benchmark.consume(WorkOSContracts2.Organizations.ConnectedAccounts.Get.route) }
            Self.record("WorkOSContracts2.Organizations.ConnectedAccounts.UpdateIdSlugHeaders.route", expected: 3) {
                Benchmark.consume(WorkOSContracts2.Organizations.ConnectedAccounts.UpdateIdSlugHeaders.route)
            }
            Self.record("WorkOSContracts2.Organizations.ConnectedAccounts.UpdateIdSlugQuery.route", expected: 3) {
                Benchmark.consume(WorkOSContracts2.Organizations.ConnectedAccounts.UpdateIdSlugQuery.route)
            }
            Self.record("WorkOSContracts2.Organizations.ConnectedAccounts.Delete.route", expected: 3) { Benchmark.consume(WorkOSContracts2.Organizations.ConnectedAccounts.Delete.route) }
            Self.record("WorkOSContracts2.Organizations.DataProviders.List.route", expected: 4) { Benchmark.consume(WorkOSContracts2.Organizations.DataProviders.List.route) }
            Self.record("WorkOSContracts2.Organizations.IssuerTrusts.List.route", expected: 4) { Benchmark.consume(WorkOSContracts2.Organizations.IssuerTrusts.List.route) }
            Self.record("WorkOSContracts2.Organizations.IssuerTrusts.Create.route", expected: 3) { Benchmark.consume(WorkOSContracts2.Organizations.IssuerTrusts.Create.route) }
            Self.record("WorkOSContracts2.Organizations.IssuerTrusts.Get.route", expected: 3) { Benchmark.consume(WorkOSContracts2.Organizations.IssuerTrusts.Get.route) }
            Self.record("WorkOSContracts2.Organizations.IssuerTrusts.Update.route", expected: 3) { Benchmark.consume(WorkOSContracts2.Organizations.IssuerTrusts.Update.route) }
            Self.record("WorkOSContracts2.Organizations.IssuerTrusts.Delete.route", expected: 3) { Benchmark.consume(WorkOSContracts2.Organizations.IssuerTrusts.Delete.route) }
            Self.record("WorkOSContracts2.Organizations.ItContacts.List.route", expected: 4) { Benchmark.consume(WorkOSContracts2.Organizations.ItContacts.List.route) }
            Self.record("WorkOSContracts2.Organizations.ItContacts.Create.route", expected: 3) { Benchmark.consume(WorkOSContracts2.Organizations.ItContacts.Create.route) }
            Self.record("WorkOSContracts2.Organizations.ItContacts.Delete.route", expected: 3) { Benchmark.consume(WorkOSContracts2.Organizations.ItContacts.Delete.route) }
            Self.record("WorkOSContracts2.Organizations.ItContacts.Invite.route", expected: 4) { Benchmark.consume(WorkOSContracts2.Organizations.ItContacts.Invite.route) }
            Self.record("WorkOSContracts2.Organizations.ItContacts.Revoke.route", expected: 4) { Benchmark.consume(WorkOSContracts2.Organizations.ItContacts.Revoke.route) }
            Self.record("WorkOSContracts2.Organizations.List.route", expected: 2) { Benchmark.consume(WorkOSContracts2.Organizations.List.route) }
            Self.record("WorkOSContracts2.Organizations.Create.route", expected: 2) { Benchmark.consume(WorkOSContracts2.Organizations.Create.route) }
            Self.record("WorkOSContracts2.Organizations.Get.route", expected: 2) { Benchmark.consume(WorkOSContracts2.Organizations.Get.route) }
            Self.record("WorkOSContracts2.Organizations.Update.route", expected: 2) { Benchmark.consume(WorkOSContracts2.Organizations.Update.route) }
            Self.record("WorkOSContracts2.Organizations.Delete.route", expected: 2) { Benchmark.consume(WorkOSContracts2.Organizations.Delete.route) }
            Self.record("WorkOSContracts2.Platform.Teams.Create.route", expected: 2) { Benchmark.consume(WorkOSContracts2.Platform.Teams.Create.route) }
            Self.record("WorkOSContracts2.Platform.Teams.Get.route", expected: 2) { Benchmark.consume(WorkOSContracts2.Platform.Teams.Get.route) }
            Self.record("WorkOSContracts2.Portal.GenerateLink.Create.route", expected: 2) { Benchmark.consume(WorkOSContracts2.Portal.GenerateLink.Create.route) }
            Self.record("WorkOSContracts2.Portal.RevokeLink.Create.route", expected: 2) { Benchmark.consume(WorkOSContracts2.Portal.RevokeLink.Create.route) }
            Self.record("WorkOSContracts2.ProtectedResources.AgentBlueprints.Replace.route", expected: 3) { Benchmark.consume(WorkOSContracts2.ProtectedResources.AgentBlueprints.Replace.route) }
            Self.record("WorkOSContracts2.ProtectedResources.AgentBlueprints.Delete.route", expected: 3) { Benchmark.consume(WorkOSContracts2.ProtectedResources.AgentBlueprints.Delete.route) }
            Self.record("WorkOSContracts2.ProtectedResources.Indicators.List.route", expected: 3) { Benchmark.consume(WorkOSContracts2.ProtectedResources.Indicators.List.route) }
            Self.record("WorkOSContracts2.ProtectedResources.Indicators.Replace.route", expected: 3) { Benchmark.consume(WorkOSContracts2.ProtectedResources.Indicators.Replace.route) }
            Self.record("WorkOSContracts2.ProtectedResources.Indicators.Delete.route", expected: 3) { Benchmark.consume(WorkOSContracts2.ProtectedResources.Indicators.Delete.route) }
            Self.record("WorkOSContracts2.ProtectedResources.Permissions.List.route", expected: 3) { Benchmark.consume(WorkOSContracts2.ProtectedResources.Permissions.List.route) }
            Self.record("WorkOSContracts2.ProtectedResources.Permissions.Create.route", expected: 3) { Benchmark.consume(WorkOSContracts2.ProtectedResources.Permissions.Create.route) }
            Self.record("WorkOSContracts2.ProtectedResources.Permissions.Replace.route", expected: 3) { Benchmark.consume(WorkOSContracts2.ProtectedResources.Permissions.Replace.route) }
            Self.record("WorkOSContracts2.ProtectedResources.Permissions.Delete.route", expected: 3) { Benchmark.consume(WorkOSContracts2.ProtectedResources.Permissions.Delete.route) }
            Self.record("WorkOSContracts2.ProtectedResources.List.route", expected: 2) { Benchmark.consume(WorkOSContracts2.ProtectedResources.List.route) }
            Self.record("WorkOSContracts2.ProtectedResources.Create.route", expected: 2) { Benchmark.consume(WorkOSContracts2.ProtectedResources.Create.route) }
            Self.record("WorkOSContracts2.ProtectedResources.Get.route", expected: 2) { Benchmark.consume(WorkOSContracts2.ProtectedResources.Get.route) }
            Self.record("WorkOSContracts2.ProtectedResources.Update.route", expected: 2) { Benchmark.consume(WorkOSContracts2.ProtectedResources.Update.route) }
            Self.record("WorkOSContracts2.ProtectedResources.Delete.route", expected: 2) { Benchmark.consume(WorkOSContracts2.ProtectedResources.Delete.route) }
            Self.record("WorkOSContracts2.Radar.Attempts.Create.route", expected: 2) { Benchmark.consume(WorkOSContracts2.Radar.Attempts.Create.route) }
            Self.record("WorkOSContracts2.Radar.Attempts.Update.route", expected: 2) { Benchmark.consume(WorkOSContracts2.Radar.Attempts.Update.route) }
            Self.record("WorkOSContracts2.Radar.Detections.Get.route", expected: 2) { Benchmark.consume(WorkOSContracts2.Radar.Detections.Get.route) }
            Self.record("WorkOSContracts2.Radar.Lists.Update.route", expected: 2) { Benchmark.consume(WorkOSContracts2.Radar.Lists.Update.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("WorkOSContracts2.Radar.Lists.Delete.route", expected: 2) { Benchmark.consume(WorkOSContracts2.Radar.Lists.Delete.route) }
            Self.record("WorkOSContracts2.Sso.Authorize.Get.route", expected: 2) { Benchmark.consume(WorkOSContracts2.Sso.Authorize.Get.route) }
            Self.record("WorkOSContracts2.Sso.Jwks.Get.route", expected: 2) { Benchmark.consume(WorkOSContracts2.Sso.Jwks.Get.route) }
            Self.record("WorkOSContracts2.Sso.Logout.Authorize.Create.route", expected: 2) { Benchmark.consume(WorkOSContracts2.Sso.Logout.Authorize.Create.route) }
            Self.record("WorkOSContracts2.Sso.Logout.Get.route", expected: 2) { Benchmark.consume(WorkOSContracts2.Sso.Logout.Get.route) }
            Self.record("WorkOSContracts2.Sso.Profile.Get.route", expected: 2) { Benchmark.consume(WorkOSContracts2.Sso.Profile.Get.route) }
            Self.record("WorkOSContracts2.Sso.Token.Create.route", expected: 2) { Benchmark.consume(WorkOSContracts2.Sso.Token.Create.route) }
        }
    }
#endif
